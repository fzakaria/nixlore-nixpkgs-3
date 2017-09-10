From: "FPtje" <FPtje@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tests/elk: Fixed failing build on i686.
Date: Sun, 10 Sep 2017 10:47:37 +0000
Message-ID: <29191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29191
X-GitHub-Login: FPtje
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Too much memory is required for the test. See: https://hydra.nixos.org/build/60147911


###### Things done
`nix-build nixos/release.nix -A tests.elk`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/29191
base-commit: ca6efcd2fe5d69ec53c04d2bdac1830aba467647
