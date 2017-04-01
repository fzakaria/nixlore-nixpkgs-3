From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] doc python: advise against withPackages
Date: Sat, 01 Apr 2017 17:03:03 +0000
Message-ID: <24537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24537
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This clarifies why use of `withPackages` is limited to other packages at best, and that it definitely should not be used in `configuration.nix`. Discovered in #24517.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24537
base-commit: 8f52ee2928dfa9f71a50d17fe3068ba782e3903b
