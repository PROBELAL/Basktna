#!/usr/bin/env bash
# Create standard labels and starter issues without duplicating existing work.
# Requires GitHub CLI: https://cli.github.com (run `gh auth login` once).
# Run from the repository root: bash .github/create-issues.sh
set -euo pipefail

ensure_label() {
  local name="$1" color="$2" description="$3"
  gh label create "$name" --color "$color" --description "$description" --force
}

echo "Ensuring project labels..."
ensure_label "bug" "d73a4a" "Something is broken"
ensure_label "enhancement" "a2eeef" "New feature or improvement"
ensure_label "task" "0e8a16" "Assigned piece of work"
ensure_label "ci/cd" "5319e7" "Pipelines and deployment"
ensure_label "FR-01 meals" "fbca04" "Meals catalog feature"
ensure_label "FR-02 plan" "fbca04" "Meal plan generator feature"
ensure_label "FR-03 saved" "fbca04" "Saved plans feature"
ensure_label "FR-04 bmi" "fbca04" "BMI and calories feature"
ensure_label "FR-05 shopping" "fbca04" "Shopping list feature"

issue_exists() {
  local marker="$1"
  gh issue list --state all --limit 100 --json title --jq '.[].title' \
    | grep -Eqi -- "$marker"
}

new_issue() {
  local title="$1" marker="$2" labels="$3" body="$4"
  if issue_exists "$marker"; then
    echo "Skipping existing issue: $marker"
  else
    gh issue create --title "$title" --label "$labels" --body "$body"
  fi
}

echo "Creating only missing starter issues..."
new_issue "[Task]: FR-01 Meals Catalog" "(Part 1:|FR-01 Meals Catalog)" "task,FR-01 meals" \
"Files: \`meal-generator/frontend/src/components/MealsCatalog/\`, \`meal-generator/backend/server.js\`

- [ ] List meals grouped by type (breakfast / lunch / dinner)
- [ ] Add a meal with name, type, price, calories, and allergens
- [ ] Delete a meal
- [ ] Show the server validation message on bad input
- [ ] Import \`mock-meals.json\` into the Meals collection

Done when: FR-01 tests pass in CI and the tab works on the dashboard."

new_issue "[Task]: FR-02 Plan Generator" "(Part 2:|FR-02 Plan Generator)" "task,FR-02 plan" \
"Files: \`meal-generator/frontend/src/components/PlanGenerator/\`, \`/api/generate-plan\`

- [ ] Generate a breakfast + lunch + dinner plan within the budget
- [ ] Apply a case-insensitive hard allergen filter
- [ ] Regenerate with different meals
- [ ] Show a clear message when the budget is too low

Done when: FR-02 tests pass in CI and the tab works on the dashboard."

new_issue "[Task]: FR-03 Saved Plans" "(Part 3:|FR-03 Saved Plans)" "task,FR-03 saved" \
"Files: \`meal-generator/frontend/src/components/SavedPlans/\`, \`/api/plans\`

- [ ] Save the current generated plan
- [ ] Compute totals on the server
- [ ] List saved plans, newest first
- [ ] Delete a saved plan

Done when: FR-03 tests pass in CI and the tab works on the dashboard."

new_issue "[Task]: FR-04 BMI & Calories" "(Part 4:|FR-04 BMI & Calories)" "task,FR-04 bmi" \
"Files: \`meal-generator/frontend/src/components/BmiCalculator/\`, \`/api/calculations\`

- [ ] Calculate BMI and its category
- [ ] Calculate daily calories using the agreed Mifflin-St Jeor assumption
- [ ] Show the last 10 calculations

Done when: FR-04 tests pass in CI and the tab works on the dashboard."

new_issue "[Task]: FR-05 Shopping List" "(Part 5:|FR-05 Shopping List)" "task,FR-05 shopping" \
"Files: \`meal-generator/frontend/src/components/ShoppingList/\`, \`/api/shopping-lists\`

- [ ] Add items by name and estimated price
- [ ] Add the three meals of a saved plan
- [ ] Mark an item as purchased
- [ ] Remove an item
- [ ] Show the estimated total

Done when: FR-05 tests pass in CI and the tab works on the dashboard."

new_issue "[Task]: Set up CI/CD and deployment" "Set up CI/CD and deployment" "task,ci/cd" \
"- [ ] Confirm CI passes on pushes and pull requests
- [ ] Protect \`main\` and require the CI checks before merging
- [ ] Confirm the CD workflow publishes the Docker image to GHCR after CI succeeds on \`main\`
- [ ] (Optional) Configure a Render deploy hook using the \`RENDER_DEPLOY_HOOK_URL\` secret
- [ ] Add the deployed application URL to the README

Done when: the CI/CD pipeline and deployment documentation are verified."

echo "Done. Existing issues were left unchanged."
