From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdf-tools: fix build
Date: Sun, 17 Jun 2018 20:49:14 +0000
Message-ID: <41940.c397905593@nixpkgs.nixlore.dev>
In-Reply-To: <41940@nixpkgs.nixlore.dev>
References: <41940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41940#issuecomment-397905593
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41940&attempt_id=cd065cfa-50bc-45c9-ad31-2a1399aa479b)

Attempted: emacsPackagesNg.pdf-tools

Partial log (click to expand)
```
Parsing tar file...
Parsing tar file...done
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dycb9719nbz5qpi96b12hafwbwsggqa0-emacs-pdf-tools-0.80
shrinking /nix/store/dycb9719nbz5qpi96b12hafwbwsggqa0-emacs-pdf-tools-0.80/share/emacs/site-lisp/elpa/pdf-tools-0.80/epdfinfo
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/dycb9719nbz5qpi96b12hafwbwsggqa0-emacs-pdf-tools-0.80
checking for references to /build in /nix/store/dycb9719nbz5qpi96b12hafwbwsggqa0-emacs-pdf-tools-0.80...
/nix/store/dycb9719nbz5qpi96b12hafwbwsggqa0-emacs-pdf-tools-0.80
```
