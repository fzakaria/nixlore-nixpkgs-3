From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yubikey-manager: 0.4.0 -> 0.7.0
Date: Fri, 29 Jun 2018 23:00:53 +0000
Message-ID: <42728.c401494251@nixpkgs.nixlore.dev>
In-Reply-To: <42728@nixpkgs.nixlore.dev>
References: <42728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42728#issuecomment-401494251
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42728&attempt_id=b4115ad1-3a92-4c51-a965-af19e5ba4077)

Attempted: python27Packages.fido2, python36Packages.fido2, yubikey-manager

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dna2wqsycapf9z7f7yn843ack6zqax58-python2.7-yubikey-manager-0.7.0
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dna2wqsycapf9z7f7yn843ack6zqax58-python2.7-yubikey-manager-0.7.0/lib  /nix/store/dna2wqsycapf9z7f7yn843ack6zqax58-python2.7-yubikey-manager-0.7.0/bin
patching script interpreter paths in /nix/store/dna2wqsycapf9z7f7yn843ack6zqax58-python2.7-yubikey-manager-0.7.0
checking for references to /build in /nix/store/dna2wqsycapf9z7f7yn843ack6zqax58-python2.7-yubikey-manager-0.7.0...
wrapping `/nix/store/dna2wqsycapf9z7f7yn843ack6zqax58-python2.7-yubikey-manager-0.7.0/bin/ykman'...
/nix/store/8ajzy9k5myrm8j2wqv3y9w9plqgma0sa-python2.7-fido2-0.3.0
/nix/store/w8z318gkijjmvyw204f9zrg98139lh2n-python3.6-fido2-0.3.0
/nix/store/dna2wqsycapf9z7f7yn843ack6zqax58-python2.7-yubikey-manager-0.7.0
```
