//
//  ContentView.swift
//  Homework 2
//
//  Created by 陳宣燁 on 2025/10/2.
//

import SwiftUI

struct RectangleBaseTop: View {
    var body: some View {
        Rectangle()
            .frame(width: 4, height: 64)
            .foregroundStyle(Color("base"))
    }
}

struct TrapezoidBaseUp: View {
    var body: some View {
        ZStack {
            Rectangle()
                .frame(width: 20, height: 48)
                .foregroundStyle(Color("base"))
                .offset(x: 0, y: 0)
            Rectangle()
                .trim(from: 0, to: 0.5)
                .frame(width: 4, height: 48)
                .foregroundStyle(Color("base"))
                .offset(x: -12, y: 0)
            Rectangle()
                .trim(from: 0, to: 0.5)
                .frame(width: 4, height: 48)
                .foregroundStyle(Color("base"))
                .scaleEffect(x: -1, y: 1, anchor: .center)
                .offset(x: 12, y: 0)
        }
    }
}

struct RectangleBaseUp: View {
    var body: some View {
        Rectangle()
            .frame(width: 44, height: 24)
            .foregroundStyle(Color("base"))
    }
}

struct TrapezoidBaseMiddle: View {
    var body: some View {
        ZStack {
            Rectangle()
                .frame(width: 72, height: 64)
                .foregroundStyle(Color("base"))
                .offset(x: 0, y: 0)
            Rectangle()
                .trim(from: 0, to: 0.5)
                .frame(width: 8, height: 64)
                .foregroundStyle(Color("base"))
                .offset(x: -40, y: 0)
            Rectangle()
                .trim(from: 0, to: 0.5)
                .frame(width: 8, height: 64)
                .foregroundStyle(Color("base"))
                .scaleEffect(x: -1, y: 1, anchor: .center)
                .offset(x: 40, y: 0)
        }
    }
}

struct TrapezoidBaseDown: View {
    var body: some View {
        ZStack {
            Rectangle()
                .frame(width: 72, height: 160)
                .foregroundStyle(Color("base"))
                .offset(x: 0, y: 0)
            Rectangle()
                .trim(from: 0.5, to: 1)
                .frame(width: 20, height: 160)
                .foregroundStyle(Color("base"))
                .offset(x: 46, y: 0)
            Rectangle()
                .trim(from: 0.5, to: 1)
                .frame(width: 20, height: 160)
                .foregroundStyle(Color("base"))
                .scaleEffect(x: -1, y: 1, anchor: .center)
                .offset(x: -46, y: 0)
        }
    }
}

struct Coin: View {
    var body: some View {
        ZStack{
            Circle()
                .frame(width: 40, height: 40)
                .foregroundStyle(Color("gold"))
            Rectangle()
                .frame(width: 16, height: 16)
                .foregroundStyle(Color("base"))
        }
    }
}

struct Taipei101: View {
    var body: some View {
        ZStack {
            RectangleBaseTop()
                .offset(y:-334)
            TrapezoidBaseUp()
                .offset(y:-277)
            RectangleBaseUp()
                .offset(y:-240)
            TrapezoidBaseMiddle()
                .offset(y:-195)
            TrapezoidBaseMiddle()
                .offset(y:-130)
            TrapezoidBaseMiddle()
                .offset(y:-65)
            TrapezoidBaseMiddle()
            TrapezoidBaseMiddle()
                .offset(y:65)
            TrapezoidBaseMiddle()
                .offset(y:130)
            TrapezoidBaseDown()
                .offset(y:243)
            Coin()
                .offset(y:163)
        }
    }
}

struct Hotel: View {
    var body : some View {
        Rectangle()
            .frame(width: 132, height: 48)
            .foregroundStyle(Color("darkred"))
            .offset(y:-3)
        Rectangle()
            .frame(width: 168, height: 48)
            .foregroundStyle(Color("darkgold"))
            .offset(y:-52)
        Circle()
            .frame(width:160)
            .foregroundStyle(Color("lightblue"))
            .offset(x:120, y:-100)
        Circle()
            .frame(width:160)
            .foregroundStyle(Color("lightblue"))
            .offset(x:-120, y:-100)
    }
}

struct ContentView: View {
    var body: some View {
        ZStack {
            Hotel()
                .offset(x:35, y:334)
            Taipei101()
                .offset(x:-70, y:32)
            Text("印\n象\n台\n北")
                .font(.system(size: 80, weight: .bold))
                .foregroundStyle(Color("darkgold"))
                .offset(x:70, y:-80)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color("lightblue"))
    }
}

#Preview {
    ContentView()
}
