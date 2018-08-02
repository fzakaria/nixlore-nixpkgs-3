From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Python interpreter updates
Date: Thu, 02 Aug 2018 14:41:08 +0000
Message-ID: <44357.c409950647@nixpkgs.nixlore.dev>
In-Reply-To: <44357@nixpkgs.nixlore.dev>
References: <44357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44357#issuecomment-409950647
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44357&attempt_id=6d156e8d-4cca-4f97-91ed-e4ddc3fba486)

Attempted: python34, python35

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/xdbjradyba2fpkydv60sicry41jslk5q-python3-3.4.9
/nix/store/xdbjradyba2fpkydv60sicry41jslk5q-python3-3.4.9/lib/python3.4/config-3.4m/install-sh: interpreter directive changed from "/bin/sh" to "/nix/store/6vqgi9d49smsbr2qxra52yhipg0yxf9f-bash-4.4-p23/bin/sh"
/nix/store/xdbjradyba2fpkydv60sicry41jslk5q-python3-3.4.9/lib/python3.4/config-3.4m/makesetup: interpreter directive changed from " /bin/sh" to "/nix/store/6vqgi9d49smsbr2qxra52yhipg0yxf9f-bash-4.4-p23/bin/sh"
/nix/store/xdbjradyba2fpkydv60sicry41jslk5q-python3-3.4.9/lib/python3.4/plat-linux/regen: interpreter directive changed from " /bin/sh" to "/nix/store/6vqgi9d49smsbr2qxra52yhipg0yxf9f-bash-4.4-p23/bin/sh"
/nix/store/xdbjradyba2fpkydv60sicry41jslk5q-python3-3.4.9/lib/python3.4/ctypes/macholib/fetch_macholib: interpreter directive changed from "/bin/sh" to "/nix/store/6vqgi9d49smsbr2qxra52yhipg0yxf9f-bash-4.4-p23/bin/sh"
/nix/store/xdbjradyba2fpkydv60sicry41jslk5q-python3-3.4.9/bin/python3.4m-config: interpreter directive changed from "/bin/sh" to "/nix/store/6vqgi9d49smsbr2qxra52yhipg0yxf9f-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/xdbjradyba2fpkydv60sicry41jslk5q-python3-3.4.9...
wrong ELF type
/nix/store/xdbjradyba2fpkydv60sicry41jslk5q-python3-3.4.9
/nix/store/kk2g4gani0nhjmzwbgkckygmdyw1c5b6-python3-3.5.6
```
