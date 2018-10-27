From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openisns: 0.98 -> 0.99
Date: Sat, 27 Oct 2018 04:31:43 +0000
Message-ID: <49209.c433589933@nixpkgs.nixlore.dev>
In-Reply-To: <49209@nixpkgs.nixlore.dev>
References: <49209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49209#issuecomment-433589933
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49209&attempt_id=870561c9-fefa-4572-ba28-0c47659b816b)

Attempted: openisns

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/215594d5rc555blm279icb5nayd9nah4-open-isns-0.99
checking for references to /build in /nix/store/215594d5rc555blm279icb5nayd9nah4-open-isns-0.99...
moving /nix/store/215594d5rc555blm279icb5nayd9nah4-open-isns-0.99/sbin/* to /nix/store/215594d5rc555blm279icb5nayd9nah4-open-isns-0.99/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/m2gj4marfz8qszkkrjghvqf52nppws36-open-isns-0.99-lib
shrinking /nix/store/m2gj4marfz8qszkkrjghvqf52nppws36-open-isns-0.99-lib/lib/libisns.so.0
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/m2gj4marfz8qszkkrjghvqf52nppws36-open-isns-0.99-lib/lib
patching script interpreter paths in /nix/store/m2gj4marfz8qszkkrjghvqf52nppws36-open-isns-0.99-lib
checking for references to /build in /nix/store/m2gj4marfz8qszkkrjghvqf52nppws36-open-isns-0.99-lib...
/nix/store/215594d5rc555blm279icb5nayd9nah4-open-isns-0.99
```
