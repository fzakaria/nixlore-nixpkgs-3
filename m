From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtomcrypt: 1.18.1 -> 1.18.2
Date: Wed, 04 Jul 2018 06:05:35 +0000
Message-ID: <42993.c402372890@nixpkgs.nixlore.dev>
In-Reply-To: <42993@nixpkgs.nixlore.dev>
References: <42993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42993#issuecomment-402372890
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42993&attempt_id=908509ad-6858-4a9b-8f94-dc6ed9a2868c)

Attempted: libtomcrypt

Partial log (click to expand)
```
install -p -d /nix/store/6ywyg9czqf5af3bd8mdzigjjg0plrnvv-libtomcrypt-1.18.2/lib/pkgconfig
install -p -m 644 libtomcrypt.pc /nix/store/6ywyg9czqf5af3bd8mdzigjjg0plrnvv-libtomcrypt-1.18.2/lib/pkgconfig/
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6ywyg9czqf5af3bd8mdzigjjg0plrnvv-libtomcrypt-1.18.2
shrinking /nix/store/6ywyg9czqf5af3bd8mdzigjjg0plrnvv-libtomcrypt-1.18.2/lib/libtomcrypt.so.1.0.1
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6ywyg9czqf5af3bd8mdzigjjg0plrnvv-libtomcrypt-1.18.2/lib
patching script interpreter paths in /nix/store/6ywyg9czqf5af3bd8mdzigjjg0plrnvv-libtomcrypt-1.18.2
checking for references to /build in /nix/store/6ywyg9czqf5af3bd8mdzigjjg0plrnvv-libtomcrypt-1.18.2...
/nix/store/6ywyg9czqf5af3bd8mdzigjjg0plrnvv-libtomcrypt-1.18.2
```
