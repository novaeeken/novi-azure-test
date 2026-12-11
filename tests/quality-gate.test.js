// Temporary negative test: remove after verifying the CI/CD quality gate.
describe('CI/CD quality gate', () => {
  it('intentionally fails to verify that deployment is blocked', () => {
    expect(false).toBe(true);
  });
});
