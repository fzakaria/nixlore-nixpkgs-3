From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] squashfuse: init at 0.1.101
Date: Tue, 06 Feb 2018 14:23:01 +0000
Message-ID: <34663.c363436727@nixpkgs.nixlore.dev>
In-Reply-To: <34663@nixpkgs.nixlore.dev>
References: <34663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34663#issuecomment-363436727
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34663&attempt_id=db954336-fb94-434b-b366-5c9b1db351d7)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/w2xl72df5dxgw2h5b3diknavhzk33g28-squashfuse-0.1.101
shrinking /nix/store/w2xl72df5dxgw2h5b3diknavhzk33g28-squashfuse-0.1.101/bin/squashfuse_ll
shrinking /nix/store/w2xl72df5dxgw2h5b3diknavhzk33g28-squashfuse-0.1.101/bin/squashfuse
gzipping man pages under /nix/store/w2xl72df5dxgw2h5b3diknavhzk33g28-squashfuse-0.1.101/share/man/
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/w2xl72df5dxgw2h5b3diknavhzk33g28-squashfuse-0.1.101/bin 
patching script interpreter paths in /nix/store/w2xl72df5dxgw2h5b3diknavhzk33g28-squashfuse-0.1.101
checking for references to /tmp/nix-build-squashfuse-0.1.101.drv-0 in /nix/store/w2xl72df5dxgw2h5b3diknavhzk33g28-squashfuse-0.1.101...
/nix/store/w2xl72df5dxgw2h5b3diknavhzk33g28-squashfuse-0.1.101
```
