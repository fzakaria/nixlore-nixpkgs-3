From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Cleanup of the 'morituri' expression.
Date: Tue, 23 Dec 2014 13:08:43 +0000
Message-ID: <5443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5443
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Replaces brittle path substitutions by patch.
- Adds `namePrefix = ""` to avoid python prefix.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5443
base-commit: 4bb1e611a2ac12ceb309566e44a172149aeb7539
