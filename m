From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdf-tools: fix build
Date: Sun, 17 Jun 2018 20:49:17 +0000
Message-ID: <41940.c397905597@nixpkgs.nixlore.dev>
In-Reply-To: <41940@nixpkgs.nixlore.dev>
References: <41940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41940#issuecomment-397905597
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41940&attempt_id=b715be93-6881-44b1-9cef-2d1455bf51c1)

Attempted: emacsPackagesNg.pdf-tools

Partial log (click to expand)
```
Parsing tar file...
Parsing tar file...done
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/91azmkyj5l4qh68naagq4p2y0l5g6w4j-emacs-pdf-tools-0.80
shrinking /nix/store/91azmkyj5l4qh68naagq4p2y0l5g6w4j-emacs-pdf-tools-0.80/share/emacs/site-lisp/elpa/pdf-tools-0.80/epdfinfo
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/91azmkyj5l4qh68naagq4p2y0l5g6w4j-emacs-pdf-tools-0.80
checking for references to /build in /nix/store/91azmkyj5l4qh68naagq4p2y0l5g6w4j-emacs-pdf-tools-0.80...
/nix/store/91azmkyj5l4qh68naagq4p2y0l5g6w4j-emacs-pdf-tools-0.80
```
