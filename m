From: "mikesperber" <mikesperber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make libusb a dependency of GnuPG only on Linux.
Date: Wed, 15 Jul 2015 08:26:19 +0000
Message-ID: <8827.c121527460@nixpkgs.nixlore.dev>
In-Reply-To: <8827@nixpkgs.nixlore.dev>
References: <8827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8827#issuecomment-121527460
X-GitHub-Login: mikesperber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

error: while evaluating the attribute ‘nativeBuildInputs’ of the derivation ‘gnupg-2.1.6’ at /afs/informatik.uni-tuebingen.de/home/sperber/build/nixpkgs/pkgs/tools/security/gnupg/21.nix:16:3:
while evaluating the attribute ‘propagatedNativeBuildInputs’ of the derivation ‘libusb-compat-0.1.5’ at /afs/informatik.uni-tuebingen.de/home/sperber/build/nixpkgs/pkgs/development/libraries/libusb/default.nix:4:3:
while evaluating the attribute ‘preFixup’ of the derivation ‘libusb-1.0.19’ at /afs/informatik.uni-tuebingen.de/home/sperber/build/nixpkgs/pkgs/development/libraries/libusb1/default.nix:4:3:
while evaluating the attribute ‘systemd’ at /afs/informatik.uni-tuebingen.de/home/sperber/build/nixpkgs/pkgs/top-level/all-packages.nix:10128:3:
while evaluating ‘callPackageWith’ at /afs/informatik.uni-tuebingen.de/home/sperber/build/nixpkgs/lib/customisation.nix:103:35, called from /afs/informatik.uni-tuebingen.de/home/sperber/build/nixpkgs/pkgs/top-level/all-packages.nix:10128:13:
while evaluating ‘makeOverridable’ at /afs/informatik.uni-tuebingen.de/home/sperber/build/nixpkgs/lib/customisation.nix:56:24, called from /afs/informatik.uni-tuebingen.de/home/sperber/build/nixpkgs/lib/customisation.nix:107:8:
while evaluating anonymous function at /afs/informatik.uni-tuebingen.de/home/sperber/build/nixpkgs/pkgs/os-specific/linux/systemd/default.nix:1:1, called from /afs/informatik.uni-tuebingen.de/home/sperber/build/nixpkgs/lib/customisation.nix:58:12:
assertion failed at /afs/informatik.uni-tuebingen.de/home/sperber/build/nixpkgs/pkgs/os-specific/linux/systemd/default.nix:8:1
