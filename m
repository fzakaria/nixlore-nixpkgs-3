From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mu: 0.9.18 -> 1.0
Date: Tue, 06 Feb 2018 21:31:17 +0000
Message-ID: <34633.c363571262@nixpkgs.nixlore.dev>
In-Reply-To: <34633@nixpkgs.nixlore.dev>
References: <34633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34633#issuecomment-363571262
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34633&attempt_id=4541157a-d5da-4534-afa1-abe6324ca726)

Partial log (click to expand)
```
 /nix/store/pvwc2pkr54z8bnh65lmbrz0h5m3pzn2h-coreutils-8.29/bin/install -c -m 644 NEWS.org '/nix/store/qqyzx9ak3jzy7r4kknnk8ny13zz7gi19-mu-1.0/share/doc/mu'
make[2]: Leaving directory '/private/tmp/nix-build-mu-1.0.drv-0/source'
make[1]: Leaving directory '/private/tmp/nix-build-mu-1.0.drv-0/source'
glibPreFixupPhase
post-installation fixup
gzipping man pages under /nix/store/qqyzx9ak3jzy7r4kknnk8ny13zz7gi19-mu-1.0/share/man/
strip is /nix/store/5a88zk3jgimdmzg8rfhvm93kxib3njf9-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/qqyzx9ak3jzy7r4kknnk8ny13zz7gi19-mu-1.0/bin
patching script interpreter paths in /nix/store/qqyzx9ak3jzy7r4kknnk8ny13zz7gi19-mu-1.0
/nix/store/qqyzx9ak3jzy7r4kknnk8ny13zz7gi19-mu-1.0
```
