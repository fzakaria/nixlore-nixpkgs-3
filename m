From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-generate-config: generate updateMicrocode
Date: Sat, 23 Dec 2017 22:13:41 +0000
Message-ID: <33018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33018
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be nice if `nixos-generate-config` generated `hardware.cpu.intel.updateMicrocode` and `hardware.cpu.amd.updateMicrocode` options (only `lib.mkDefault`).

Processors without microcode update might run with misbehaving flashed microcode: https://lists.debian.org/debian-devel/2017/06/msg00308.html

/cc @copumpkin

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33018
