From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: QSql drivers missing
Date: Tue, 13 Aug 2019 01:42:49 +0000
Message-ID: <66547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66547
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
QSql has many drivers, listed here: https://doc.qt.io/qt-5/sql-driver.html
In NixOS `19.03` only `sqlite`, `mysql`, and `psql` are available. I would like to be able to utilize more/all of the available drivers, but I don't know how.

### Steps to reproduce
Open up the `kate` text editor, enable the SQL Plugin, attempt to add a new connection and note only limited drivers are available.

## Technical details

Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.58, NixOS, 19.03.173228.93ea6db29cc (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.173228.93ea6db29cc, nixos-impala-18.03.133402.cb0e20d6db9, nixos-jellyfish-18.09.2574.a7e559a5504, nixos-unstable-19.09pre186857.239fffc90d7"`
 - channels(aaron): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


cc @ttuegel in case you have any ideas.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/66547
