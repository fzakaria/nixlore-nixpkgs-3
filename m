From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/ohMyZsh: allow multiple derivations in `ZSH_CUSTOM`
Date: Sun, 05 Aug 2018 15:23:09 +0000
Message-ID: <43282.c410527340@nixpkgs.nixlore.dev>
In-Reply-To: <43282@nixpkgs.nixlore.dev>
References: <43282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43282#issuecomment-410527340
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43282&attempt_id=e5a71773-2c4e-40e3-90eb-5175534d1db3)

Attempted: lambda-mod-zsh-theme, nix-zsh-completions

Partial log (click to expand)
```
building
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/l2fbkaa0cgmfs4qx80hvllrlw29fy4mi-nix-zsh-completions-0.4.0
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/l2fbkaa0cgmfs4qx80hvllrlw29fy4mi-nix-zsh-completions-0.4.0
checking for references to /build in /nix/store/l2fbkaa0cgmfs4qx80hvllrlw29fy4mi-nix-zsh-completions-0.4.0...
/nix/store/igq8lbcfcxmmkcsrcv39wr39n7wrr1pm-lambda-mod-zsh-theme-unstable-2017-10-08
/nix/store/l2fbkaa0cgmfs4qx80hvllrlw29fy4mi-nix-zsh-completions-0.4.0
```
