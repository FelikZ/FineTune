@MainActor
protocol AudioProcessMonitoring: AnyObject {
    var activeApps: [AudioApp] { get }
    /// Whether any of the app's processes is doing audio IO. Must be cheap: it is called for
    /// every app on each popup redraw.
    func isStreaming(_ app: AudioApp) -> Bool
    var onAppsChanged: (([AudioApp]) -> Void)? { get set }

    func start()
    func stop()
}
