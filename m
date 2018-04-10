From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dit: init at 0.4
Date: Tue, 10 Apr 2018 06:42:14 +0000
Message-ID: <38670.c379991354@nixpkgs.nixlore.dev>
In-Reply-To: <38670@nixpkgs.nixlore.dev>
References: <38670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38670#issuecomment-379991354
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38670&attempt_id=c29cadbf-06b8-47b1-9f64-31a5bda11beb)

Attempted: dit

Partial log (click to expand)
```
make[2]: Leaving directory '/build/dit-0.4'
make[1]: Leaving directory '/build/dit-0.4'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2r7crkbxafvqljw41b0fkhk7xsp4zdj7-dit-0.4
shrinking /nix/store/2r7crkbxafvqljw41b0fkhk7xsp4zdj7-dit-0.4/bin/dit
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/2r7crkbxafvqljw41b0fkhk7xsp4zdj7-dit-0.4/bin
patching script interpreter paths in /nix/store/2r7crkbxafvqljw41b0fkhk7xsp4zdj7-dit-0.4
checking for references to /build in /nix/store/2r7crkbxafvqljw41b0fkhk7xsp4zdj7-dit-0.4...
/nix/store/2r7crkbxafvqljw41b0fkhk7xsp4zdj7-dit-0.4
```
