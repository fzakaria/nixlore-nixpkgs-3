From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ibus: 1.5.16 -> 1.5.17, fix
Date: Wed, 01 Nov 2017 16:53:30 +0000
Message-ID: <31094.c341167142@nixpkgs.nixlore.dev>
In-Reply-To: <31094@nixpkgs.nixlore.dev>
References: <31094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31094#issuecomment-341167142
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: while evaluating anonymous function at /run/user/1000/nix-rebuild-amount-EstARSxV:13:12, called from /run/user/1000/nix-rebuild-amount-WfmnwnPI/lib/attrsets.nix:199:52:
while evaluating the attribute ‘x86_64-linux’ at /run/user/1000/nix-rebuild-amount-WfmnwnPI/lib/attrsets.nix:185:41:
while evaluating anonymous function at /run/user/1000/nix-rebuild-amount-WfmnwnPI/pkgs/top-level/release-lib.nix:66:6, called from /run/user/1000/nix-rebuild-amount-WfmnwnPI/lib/attrsets.nix:282:43:
while evaluating ‘hydraJob’ at /run/user/1000/nix-rebuild-amount-WfmnwnPI/lib/customisation.nix:157:14, called from /run/user/1000/nix-rebuild-amount-WfmnwnPI/pkgs/top-level/release-lib.nix:66:14:
while evaluating the attribute ‘drvPath’ at /run/user/1000/nix-rebuild-amount-WfmnwnPI/lib/customisation.nix:174:13:
while evaluating the attribute ‘drvPath’ at /run/user/1000/nix-rebuild-amount-WfmnwnPI/lib/customisation.nix:145:40:
while evaluating the attribute ‘nativeBuildInputs’ of the derivation ‘adapta-gtk-theme-3.91.2.147’ at /run/user/1000/nix-rebuild-amount-WfmnwnPI/pkgs/stdenv/generic/make-derivation.nix:98:11:
while evaluating the attribute ‘buildInputs’ of the derivation ‘gnome-shell-3.24.3’ at /run/user/1000/nix-rebuild-amount-WfmnwnPI/pkgs/stdenv/generic/make-derivation.nix:98:11:
while evaluating the attribute ‘buildInputs’ of the derivation ‘gnome-control-center-3.24.3’ at /run/user/1000/nix-rebuild-amount-WfmnwnPI/pkgs/stdenv/generic/make-derivation.nix:98:11:
while evaluating ‘getOutput’ at /run/user/1000/nix-rebuild-amount-WfmnwnPI/lib/attrsets.nix:450:23, called from undefined position:
while evaluating anonymous function at /run/user/1000/nix-rebuild-amount-WfmnwnPI/pkgs/stdenv/generic/make-derivation.nix:63:15, called from undefined position:
while evaluating ‘callPackageWith’ at /run/user/1000/nix-rebuild-amount-WfmnwnPI/lib/customisation.nix:113:35, called from /run/user/1000/nix-rebuild-amount-WfmnwnPI/pkgs/top-level/all-packages.nix:1474:10:
while evaluating ‘makeOverridable’ at /run/user/1000/nix-rebuild-amount-WfmnwnPI/lib/customisation.nix:72:24, called from /run/user/1000/nix-rebuild-amount-WfmnwnPI/lib/customisation.nix:117:8:
anonymous function at /run/user/1000/nix-rebuild-amount-WfmnwnPI/pkgs/tools/inputmethods/ibus/default.nix:1:1 called without required argument ‘gconf’, at /run/user/1000/nix-rebuild-amount-WfmnwnPI/lib/customisation.nix:74:12

```
