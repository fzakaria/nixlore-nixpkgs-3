From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdf-tools: fix build
Date: Sun, 17 Jun 2018 20:49:33 +0000
Message-ID: <41940.c397905616@nixpkgs.nixlore.dev>
In-Reply-To: <41940@nixpkgs.nixlore.dev>
References: <41940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41940#issuecomment-397905616
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41940&attempt_id=3d0ce909-e5c0-40e5-be78-9276191ff91d)

Attempted: emacsPackagesNg.pdf-tools

Partial log (click to expand)
```
Warning: Unknown macro property font-lock in pdf-virtual-define-adapter
Warning: Unknown macro property imenu in pdf-virtual-define-adapter
Done (Total of 15 files compiled, 2 skipped)
Parsing tar file...
Parsing tar file...done
glibPreFixupPhase
post-installation fixup
strip is /nix/store/8q05v40n0f7amgw70pk6bkb23r7hrzgn-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/h5sx8sjn84kwdwmz1gp89pinmmh13qdf-emacs-pdf-tools-0.80
/nix/store/h5sx8sjn84kwdwmz1gp89pinmmh13qdf-emacs-pdf-tools-0.80
```
