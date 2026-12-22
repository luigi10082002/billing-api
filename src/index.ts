function formatCents(cents: number): string {
  const reais = cents / 100;
  return new Intl.NumberFormat("pt-BR", { style: "currency", currency: "BRL" }).format(reais);
}

console.log(formatCents(1990));
console.log(formatCents(150000));
