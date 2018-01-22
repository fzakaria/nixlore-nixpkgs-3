From: "bledari" <bledari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Enable oracle server jre and other oracle java binaries for nix
Date: Mon, 22 Jan 2018 06:26:22 +0000
Message-ID: <34131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34131
X-GitHub-Login: bledari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Cannot install official java.

So, I guess I'm not the only one who wants official java on his machine. Make it possible and easy and production ready, please.


### Steps to reproduce
nix-env -iA nixos.oraclejre  (or oracleserverjre)


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

Gives error I am using virtualbox nix image

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34131
