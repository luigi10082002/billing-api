import { expect, test } from "vitest";
import { formatCents } from "../src/lib/money.js";

test("formats cents as BRL", () => {
  expect(formatCents(1990)).toContain("19,90");
  expect(formatCents(0)).toContain("0,00");
  expect(formatCents(150000)).toContain("1.500,00");
});
