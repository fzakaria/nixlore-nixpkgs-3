From: "Aminion" <Aminion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: postgres initdb doesn't work from command line in nix-shell
Date: Mon, 16 Mar 2020 15:30:47 +0000
Message-ID: <82732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82732
X-GitHub-Login: Aminion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Сalling initdb command leads to error

Command call log:
`initdb: file "/nix/store/ig7v414akarh5585a3n311s1g2djfahg-build-tools-wrapper/share/postgresql/postgres.bki" does not exist
This might mean you have a corrupted installation or identified
the wrong directory with the invocation option -L.
`

It seems that  [this](https://github.com/NixOS/nixpkgs/issues/23655) bug is still actual, but for nix-shell, not NixOS itself

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.0-40-generic, Ubuntu, 19.10 (Eoan Ermine)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels([user]): `"nixpkgs-20.03pre212770.cc1ae9f21b9"`
 - nixpkgs: `/home/[user]/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/82732
