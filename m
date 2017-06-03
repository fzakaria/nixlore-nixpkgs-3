From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Datadog: package update + module refactoring
Date: Sat, 03 Jun 2017 12:21:16 +0000
Message-ID: <26350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26350
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
I have previously updated and changed the API of the datadog service. As per request, I have reverted that and I'm submitting it as a pull request instead. Additionally to previous work, I'm also providing an additional patch that brings back the old API without sacrificing any of the new one. Personally I think users should simply upgrade to (what I think is) a much more flexible API.

###### Things done
The upgrade itself is deployed on actual machines running now and works great. The backwards compatibility patch was only tested for evaluation with `nixos-rebuild dry-run`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/26350
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
