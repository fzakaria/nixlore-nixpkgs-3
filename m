From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-rotate-key: 1.0.3 -> 1.0.4
Date: Sun, 18 Nov 2018 19:30:54 +0000
Message-ID: <50594.c439718890@nixpkgs.nixlore.dev>
In-Reply-To: <50594@nixpkgs.nixlore.dev>
References: <50594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50594#issuecomment-439718890
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50594&attempt_id=8dc358ed-1da3-4b18-9391-6aa6ef17351a)

Attempted: aws-rotate-key

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/iyg5fhsgiadi8bp5f1dmmcwwv2p3cp10-aws-rotate-key-1.0.4-bin
shrinking /nix/store/iyg5fhsgiadi8bp5f1dmmcwwv2p3cp10-aws-rotate-key-1.0.4-bin/bin/aws-rotate-key
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/iyg5fhsgiadi8bp5f1dmmcwwv2p3cp10-aws-rotate-key-1.0.4-bin/bin
patching script interpreter paths in /nix/store/iyg5fhsgiadi8bp5f1dmmcwwv2p3cp10-aws-rotate-key-1.0.4-bin
checking for references to /build in /nix/store/iyg5fhsgiadi8bp5f1dmmcwwv2p3cp10-aws-rotate-key-1.0.4-bin...
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
/nix/store/iyg5fhsgiadi8bp5f1dmmcwwv2p3cp10-aws-rotate-key-1.0.4-bin
```
