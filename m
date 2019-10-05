From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linuxPackages.blcr: mark as broken
Date: Sat, 05 Oct 2019 17:17:00 +0000
Message-ID: <70480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70480
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build currently fails[1] because the kernel version check only accounts for
2.* and 3.*.

This package has been broken for a while, however, so rather than attempt to
figure out if it can be made to work with 4.* and older, just mark it broken
for now.

For ZHF[2]

[1]: https://hydra.nixos.org/build/102520936
[2]: https://github.com/NixOS/nixpkgs/issues/68361

---
GitHub: https://github.com/NixOS/nixpkgs/pull/70480
base-commit: cb279c60461800d628a9be6f4902e26e1f1b8fb9
