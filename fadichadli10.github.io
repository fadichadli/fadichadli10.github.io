<!DOCTYPE html>
<html lang="fr">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>SmartEnergy 2025</title>
  <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
  <link href="https://cdn.jsdelivr.net/npm/tailwindcss@3.4.4/dist/tailwind.min.css" rel="stylesheet">
</head>
<body class="bg-gray-50 text-gray-900 transition-colors duration-300">

  <!-- HEADER -->
  <header class="w-full py-6 px-8 flex justify-between items-center bg-white shadow-sm">
    <h1 class="text-2xl font-bold">SmartEnergy 2025</h1>
    <button id="darkModeBtn" class="bg-blue-600 text-white px-6 py-2 rounded-2xl text-lg">Dark Mode</button>
  </header>

  <!-- ALERT -->
  <div id="alert" class="hidden bg-yellow-500 text-black px-4 py-2 text-center">Alerte : Pic de consommation détecté !</div>

  <!-- HERO -->
  <section class="text-center py-20 px-6">
    <h2 class="text-5xl font-extrabold mb-4">Surveille ta consommation d'énergie en temps réel.</h2>
    <p class="text-xl text-gray-600 max-w-2xl mx-auto mb-8">
      Un système intelligent basé sur IoT + IA qui analyse, détecte les gaspillages, et réduit ta facture.
    </p>
    <button id="scrollCalculator" class="bg-blue-600 text-white px-8 py-4 rounded-2xl text-xl">Calculer mes économies</button>
  </section>

  <!-- CALCULATOR -->
  <section id="calculator" class="py-16 px-8 max-w-4xl mx-auto bg-white rounded-2xl shadow-md">
    <h3 class="text-3xl font-bold text-center mb-8">Calcule tes économies potentielles</h3>
    <div class="grid grid-cols-1 md:grid-cols-2 gap-4 mb-4">
      <input id="usage" type="number" placeholder="Consommation mensuelle (kWh)" class="px-4 py-2 border rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500">
      <input id="rate" type="number" placeholder="Tarif par kWh (€)" class="px-4 py-2 border rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500">
    </div>
    <button id="calculateBtn" class="mb-4 bg-blue-600 text-white px-6 py-2 rounded-lg">Calculer</button>
    <p id="savings" class="text-center text-green-600"></p>
  </section>

  <!-- CHART -->
  <section class="py-12 px-8 flex flex-col items-center bg-white">
    <h3 class="text-3xl font-bold mb-4">Aperçu de ton Dashboard</h3>
    <canvas id="consumptionChart" class="max-w-3xl w-full h-64"></canvas>
  </section>

  <!-- FOOTER -->
  <footer class="py-6 text-center bg-white">
    © 2025 SmartEnergy — Créé pour un avenir plus intelligent.
  </footer>

  <script>
    // Dark Mode
    const btn = document.getElementById('darkModeBtn');
    btn.addEventListener('click', () => {
      document.body.classList.toggle('bg-gray-900');
      document.body.classList.toggle('text-white');
    });

    // Alert automatique
    const alertDiv = document.getElementById('alert');
    setInterval(() => {
      alertDiv.classList.remove('hidden');
      setTimeout(() => alertDiv.classList.add('hidden'), 5000);
    }, 10000);

    // Scroll to calculator
    document.getElementById('scrollCalculator').addEventListener('click', () => {
      document.getElementById('calculator').scrollIntoView({ behavior: 'smooth' });
    });

    // Calculator
    document.getElementById('calculateBtn').addEventListener('click', () => {
      const usage = parseFloat(document.getElementById('usage').value) || 0;
      const rate = parseFloat(document.getElementById('rate').value) || 0;
      const savings = (usage * 0.1 * rate).toFixed(2);
      document.getElementById('savings').textContent = `Économies estimées : ${savings} €/mois avec SmartEnergy !`;
    });

    // Chart
    const ctx = document.getElementById('consumptionChart').getContext('2d');
    const chart = new Chart(ctx, {
      type: 'line',
      data: {
        labels: ['Lundi', 'Mardi', 'Mercredi', 'Jeudi', 'Vendredi', 'Samedi', 'Dimanche'],
        datasets: [{
          label: 'Consommation (kWh)',
          data: [12, 15, 10, 18, 14, 9, 11],
          borderColor: '#3b82f6',
          backgroundColor: 'rgba(59, 130, 246, 0.2)',
          fill: true,
          tension: 0.4
        }]
      },
      options: { responsive: true, plugins: { legend: { display: true } } }
    });
  </script>

</body>
</html>
