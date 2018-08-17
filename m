From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwup: 1.2.3 -> 1.2.5
Date: Fri, 17 Aug 2018 11:08:04 +0000
Message-ID: <45239.c413832867@nixpkgs.nixlore.dev>
In-Reply-To: <45239@nixpkgs.nixlore.dev>
References: <45239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45239#issuecomment-413832867
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45239&attempt_id=f1252714-a4f1-40c4-844d-b64eb317aa68)

Attempted: fwup

Partial log (click to expand)
```
 /nix/store/ky1iq8hmr1b958d8fcaggpyaxhnfa8a6-coreutils-8.29/bin/install -c img2fwup '/nix/store/1vqzhsbgvhxfkr6ii0lzcr8gh0q32s4q-fwup-1.2.5/bin'
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-fwup-1.2.5.drv-0/source'
make[1]: Leaving directory '/private/tmp/nix-build-fwup-1.2.5.drv-0/source'
post-installation fixup
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/1vqzhsbgvhxfkr6ii0lzcr8gh0q32s4q-fwup-1.2.5/bin
patching script interpreter paths in /nix/store/1vqzhsbgvhxfkr6ii0lzcr8gh0q32s4q-fwup-1.2.5
/nix/store/1vqzhsbgvhxfkr6ii0lzcr8gh0q32s4q-fwup-1.2.5/bin/img2fwup: interpreter directive changed from "/bin/bash" to "/nix/store/hp9yq2m1i066irvasv20zr2lmj54fk9h-bash-4.4-p23/bin/bash"
/nix/store/1vqzhsbgvhxfkr6ii0lzcr8gh0q32s4q-fwup-1.2.5
```
