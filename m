From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xidel: 0.8.4 -> 0.9.6
Date: Wed, 28 Feb 2018 05:29:04 +0000
Message-ID: <36096.c369126352@nixpkgs.nixlore.dev>
In-Reply-To: <36096@nixpkgs.nixlore.dev>
References: <36096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36096#issuecomment-369126352
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36096&attempt_id=e9ba3f95-99f0-4f03-881f-ff5c0d18af7c)

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1fxha1zsb54kakf7y59a8sqdav71lvgr-xidel-0.9.6
shrinking /nix/store/1fxha1zsb54kakf7y59a8sqdav71lvgr-xidel-0.9.6/bin/xidel
gzipping man pages under /nix/store/1fxha1zsb54kakf7y59a8sqdav71lvgr-xidel-0.9.6/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/1fxha1zsb54kakf7y59a8sqdav71lvgr-xidel-0.9.6/bin 
patching script interpreter paths in /nix/store/1fxha1zsb54kakf7y59a8sqdav71lvgr-xidel-0.9.6
checking for references to /tmp/nix-build-xidel-0.9.6.drv-0 in /nix/store/1fxha1zsb54kakf7y59a8sqdav71lvgr-xidel-0.9.6...
/nix/store/1fxha1zsb54kakf7y59a8sqdav71lvgr-xidel-0.9.6
```
