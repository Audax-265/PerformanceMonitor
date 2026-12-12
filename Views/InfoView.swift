import SwiftUI

struct InfoView: View {

    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "speedometer")
                .font(.system(size: 60))
                .foregroundStyle(.green)

            Text("PerformanceMonitor")
                .font(.title)
                .bold()

            Text("Aplicación de análisis y monitoreo del rendimiento.")

            Text("Utilizaremos Instruments para identificar y optimizar problemas de rendimiento.")
                .multilineTextAlignment(.center)
                .foregroundStyle(.secondary)
        }
        .padding()
        .navigationTitle("Información")
    }
}
