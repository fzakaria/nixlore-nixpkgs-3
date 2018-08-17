From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffstat: 1.61 -> 1.62
Date: Fri, 17 Aug 2018 11:29:28 +0000
Message-ID: <45243.c413837099@nixpkgs.nixlore.dev>
In-Reply-To: <45243@nixpkgs.nixlore.dev>
References: <45243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45243#issuecomment-413837099
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45243&attempt_id=705cbdc9-9b0f-41e1-90ab-074ae16b962e)

Attempted: diffstat

Partial log (click to expand)
```
install flags: SHELL=/nix/store/hp9yq2m1i066irvasv20zr2lmj54fk9h-bash-4.4-p23/bin/bash install
mkdir -p /nix/store/515k82nfx8ykd0byyx03hfw3zxqsdkhf-diffstat-1.62/bin /nix/store/515k82nfx8ykd0byyx03hfw3zxqsdkhf-diffstat-1.62/share/man/man1
/nix/store/ky1iq8hmr1b958d8fcaggpyaxhnfa8a6-coreutils-8.29/bin/install -c diffstat /nix/store/515k82nfx8ykd0byyx03hfw3zxqsdkhf-diffstat-1.62/bin/diffstat
/nix/store/ky1iq8hmr1b958d8fcaggpyaxhnfa8a6-coreutils-8.29/bin/install -c -m 644 ./diffstat.1 /nix/store/515k82nfx8ykd0byyx03hfw3zxqsdkhf-diffstat-1.62/share/man/man1/diffstat.1
post-installation fixup
gzipping man pages under /nix/store/515k82nfx8ykd0byyx03hfw3zxqsdkhf-diffstat-1.62/share/man/
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/515k82nfx8ykd0byyx03hfw3zxqsdkhf-diffstat-1.62/bin
patching script interpreter paths in /nix/store/515k82nfx8ykd0byyx03hfw3zxqsdkhf-diffstat-1.62
/nix/store/515k82nfx8ykd0byyx03hfw3zxqsdkhf-diffstat-1.62
```
