From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add epeg
Date: Sat, 05 May 2018 05:31:09 +0000
Message-ID: <39881.c386780956@nixpkgs.nixlore.dev>
In-Reply-To: <39881@nixpkgs.nixlore.dev>
References: <39881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39881#issuecomment-386780956
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39881&attempt_id=43103b43-f37e-4d15-8df7-e50893dbf9ae)

Attempted: epeg

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1nhdsrn10nq7ndv44li0h9pb003ih6r0-epeg-0.9.1.042
shrinking /nix/store/1nhdsrn10nq7ndv44li0h9pb003ih6r0-epeg-0.9.1.042/bin/epeg
shrinking /nix/store/1nhdsrn10nq7ndv44li0h9pb003ih6r0-epeg-0.9.1.042/lib/libepeg.so.0.9.1
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1nhdsrn10nq7ndv44li0h9pb003ih6r0-epeg-0.9.1.042/lib  /nix/store/1nhdsrn10nq7ndv44li0h9pb003ih6r0-epeg-0.9.1.042/bin
patching script interpreter paths in /nix/store/1nhdsrn10nq7ndv44li0h9pb003ih6r0-epeg-0.9.1.042
checking for references to /build in /nix/store/1nhdsrn10nq7ndv44li0h9pb003ih6r0-epeg-0.9.1.042...
/nix/store/1nhdsrn10nq7ndv44li0h9pb003ih6r0-epeg-0.9.1.042
```
