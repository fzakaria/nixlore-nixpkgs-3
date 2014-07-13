From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Adds GHC 7.8.3
Date: Sun, 13 Jul 2014 20:32:09 +0000
Message-ID: <3264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3264
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to work well for GHC 7.8.3.  @peti has some additional changes in #3232 that seem very interesting (static binaries! will they be fully static?).
#3232 also adds profiling and non-profiling variants as well as what I believe are specifics to ensure binaries are built via Hydra.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3264
base-commit: a9858101bc535e3bd08c17e5d052c7083217d5ca
