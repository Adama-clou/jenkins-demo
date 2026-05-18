echo "Exécution des tests..."
if [ -f app.sh ]; then
  echo "TEST OK : app.sh présent"
  exit 0
else
  echo "TEST KO"
  exit 1
fi