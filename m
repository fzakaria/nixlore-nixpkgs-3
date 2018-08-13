From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] servant-sphinx-documentation: fix sha256sum
Date: Mon, 13 Aug 2018 11:30:16 +0000
Message-ID: <44948.c412488289@nixpkgs.nixlore.dev>
In-Reply-To: <44948@nixpkgs.nixlore.dev>
References: <44948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44948#issuecomment-412488289
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44948&attempt_id=bafb914d-4103-4264-bae8-e5a6fe31b057)

Attempted: haskellPackages.servant

Partial log (click to expand)
```
Preprocessing test suite 'doctests' for servant-0.14.1..
installing
Installing library in /nix/store/kjjrlsfw9pwgqk0vqyaqjjzapd9gidpm-servant-0.14.1/lib/ghc-8.4.3/servant-0.14.1
post-installation fixup
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/kjjrlsfw9pwgqk0vqyaqjjzapd9gidpm-servant-0.14.1/lib
patching script interpreter paths in /nix/store/kjjrlsfw9pwgqk0vqyaqjjzapd9gidpm-servant-0.14.1
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/j0350jklknky2j075966z7rhwdr706m8-servant-0.14.1-doc
/nix/store/kjjrlsfw9pwgqk0vqyaqjjzapd9gidpm-servant-0.14.1
```
