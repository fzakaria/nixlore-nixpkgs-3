From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CI: PRs with `Assisted-by:` commits are (wrongly) labelled `llm-assisted`
Date: Sun, 13 Dec 2026 23:59:32 +0000
Message-ID: <602126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/602126
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213235932.3w1b9Byk7WtjvesGeD9uo7kmm3qdxXnBqnM8pmqvtME@z>

[The Automation/AI Policy in CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) requires disclosures of non-trivial automation during contribution, which is not limited to LLM-based AI tools.

However, current CI labels every PR which contains the "Assisted-by:" commit messages as `llm-assisted`, which is not aligned to the Automation/AI Policy.

Possible solutions include:
* Give the `llm-assisted` label a better name
* Add another label and instruct contributors in `CONTRIBUTING.md` to manually add the appropriate label from their PRs when LLMs are not involved.
  * Current CI will add the `llm-assisted` label back after it is manually removed.
* Introduce more informative `Assisted-by:` statements to distinguish LLM-assisted commits from other kinds of automation.

Tagging people and teams who might be interested:
- @NixOS/nixpkgs-core
- @NixOS/nixpkgs-ci

---
GitHub: https://github.com/NixOS/nixpkgs/issues/602126
