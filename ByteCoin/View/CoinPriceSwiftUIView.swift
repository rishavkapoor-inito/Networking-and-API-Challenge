//
//  CoinPriceSwiftUIView.swift
//  ByteCoin
//
//  Created by User on 23/08/25.
//  Copyright © 2025 The App Brewery. All rights reserved.
//

import SwiftUI

struct CoinPriceSwiftUIView: View {
    @StateObject private var vm = CoinPriceViewModel()
    
    var body: some View {
        ZStack{
            Color("Background Color").ignoresSafeArea()
            
            VStack(spacing: 24) {
                VStack(spacing: 8) {
                    Text("ByteCoin")
                        .fontWeight(.thin)
                        .foregroundColor(Color("Title Color"))
                        .font(.system(size: 50))
                    HStack(spacing: 8){
                        Text(vm.priceText)
                            .font(.largeTitle).monospacedDigit()
                        Text(vm.selectedCurrency)
                            .foregroundStyle(.secondary)
                    }
                    
                }
                
                Spacer()
                
                Picker("Currency", selection: $vm.selectedCurrency) {
                    ForEach(vm.coinManager.currencyArray, id: \.self) { code in
                        Text(code).tag(code)
                    }
                }
                .pickerStyle(.wheel)
                .frame(maxHeight: 150)
            }
            
            .padding()
            .overlay {
                if vm.isLoading {
                    ZStack {
                        Color.black.opacity(0.15).ignoresSafeArea()
                        ProgressView().scaleEffect(1.3)
                    }
                }
            }
            .onAppear {
                vm.fetch()
            }
            .onChange(of: vm.selectedCurrency) { _ in
                vm.fetch()
            }
            .alert("Error", isPresented: .constant(vm.alertMessage != nil), actions: {
                Button("Dismiss") { vm.alertMessage = nil }
            }, message: {
                Text(vm.alertMessage ?? "")
            })
        }
    }
    
    
}

