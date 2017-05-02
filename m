From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xsv: fixup
Date: Tue, 02 May 2017 18:48:46 +0000
Message-ID: <25449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25449
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Without this there's an eval error, when running ```nix-env -f '<nixpkgs>' --query --available --json```.
```
derivation ‘xsv-0.11.0’ has invalid meta attribute ‘override’
derivation ‘xsv-0.11.0’ has invalid meta attribute ‘overrideDerivation’
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25449
base-commit: b88296818de1f96745d529317c6047f651bade5b
