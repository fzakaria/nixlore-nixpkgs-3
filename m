From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python37 has a runtime dependency on openssl-dev
Date: Mon, 03 Dec 2018 18:16:01 +0000
Message-ID: <51465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51465
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
$ nix-store -qR $(nix-build -A python3) | grep dev
/nix/store/45ji26zar3sf62b0ahvly0y8a1szad8r-openssl-1.0.2p-dev
```


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51465
