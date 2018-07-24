From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pet: init at 0.3.2
Date: Tue, 24 Jul 2018 14:28:10 +0000
Message-ID: <44033.c407426672@nixpkgs.nixlore.dev>
In-Reply-To: <44033@nixpkgs.nixlore.dev>
References: <44033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44033#issuecomment-407426672
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44033&attempt_id=1496d6e0-c762-4d88-8f22-3604288dbb0c)

Attempted: pet

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/a57syhxv4w5b1jx1a57iad9202qcx7pn-pet-0.3.2-bin
shrinking /nix/store/a57syhxv4w5b1jx1a57iad9202qcx7pn-pet-0.3.2-bin/bin/pet
strip is /nix/store/a3nk8z2i7m7wa3jdckgv710n7j3yx4b5-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a57syhxv4w5b1jx1a57iad9202qcx7pn-pet-0.3.2-bin/bin
patching script interpreter paths in /nix/store/a57syhxv4w5b1jx1a57iad9202qcx7pn-pet-0.3.2-bin
checking for references to /build in /nix/store/a57syhxv4w5b1jx1a57iad9202qcx7pn-pet-0.3.2-bin...
strip is /nix/store/a3nk8z2i7m7wa3jdckgv710n7j3yx4b5-binutils-2.30/bin/strip
/nix/store/a57syhxv4w5b1jx1a57iad9202qcx7pn-pet-0.3.2-bin
```
