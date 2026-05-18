export default function Home() {
  return (
    <main className="min-h-screen flex flex-col items-center justify-center bg-gray-50 p-8">
      <div className="max-w-2xl text-center space-y-6">
        <h1 className="text-4xl font-bold text-gray-900">StellarPayroll Africa</h1>
        <p className="text-lg text-gray-600">
          Open-source payroll disbursement for African SMEs — built on the Stellar network.
        </p>
        <div className="flex gap-4 justify-center flex-wrap">
          <span className="px-3 py-1 bg-blue-100 text-blue-800 rounded-full text-sm">Nigeria 🇳🇬</span>
          <span className="px-3 py-1 bg-blue-100 text-blue-800 rounded-full text-sm">Ghana 🇬🇭</span>
          <span className="px-3 py-1 bg-blue-100 text-blue-800 rounded-full text-sm">Kenya 🇰🇪</span>
        </div>
        <div className="grid grid-cols-3 gap-4 text-sm mt-8">
          <div className="bg-white rounded-lg p-4 shadow-sm border">
            <div className="font-semibold text-gray-900">&lt; $0.001</div>
            <div className="text-gray-500">per transaction</div>
          </div>
          <div className="bg-white rounded-lg p-4 shadow-sm border">
            <div className="font-semibold text-gray-900">3–5 sec</div>
            <div className="text-gray-500">settlement</div>
          </div>
          <div className="bg-white rounded-lg p-4 shadow-sm border">
            <div className="font-semibold text-gray-900">Mobile money</div>
            <div className="text-gray-500">no bank needed</div>
          </div>
        </div>
        <p className="text-sm text-gray-400 mt-8">Dashboard coming soon — MVP in development</p>
      </div>
    </main>
  );
}
