From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] theft: 0.4.3 -> 0.4.4
Date: Thu, 08 Nov 2018 20:06:32 +0000
Message-ID: <49935.c437137816@nixpkgs.nixlore.dev>
In-Reply-To: <49935@nixpkgs.nixlore.dev>
References: <49935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49935#issuecomment-437137816
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49935&attempt_id=fe339171-f9bb-4434-bf85-712eb803ce16)

Attempted: theft

Partial log (click to expand)
```
install -c inc/theft_types.h /nix/store/vzbbi9wdy9qrwlshp7b3c0mqxnazrz75-theft-0.4.4/include/
install -d /nix/store/vzbbi9wdy9qrwlshp7b3c0mqxnazrz75-theft-0.4.4/share/pkgconfig/
install -c build/libtheft.pc /nix/store/vzbbi9wdy9qrwlshp7b3c0mqxnazrz75-theft-0.4.4/share/pkgconfig/
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vzbbi9wdy9qrwlshp7b3c0mqxnazrz75-theft-0.4.4
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vzbbi9wdy9qrwlshp7b3c0mqxnazrz75-theft-0.4.4/lib
patching script interpreter paths in /nix/store/vzbbi9wdy9qrwlshp7b3c0mqxnazrz75-theft-0.4.4
checking for references to /build in /nix/store/vzbbi9wdy9qrwlshp7b3c0mqxnazrz75-theft-0.4.4...
/nix/store/vzbbi9wdy9qrwlshp7b3c0mqxnazrz75-theft-0.4.4
```
