From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cholmod-extra: init at 1.2.0
Date: Wed, 10 Oct 2018 19:27:25 +0000
Message-ID: <48172.c428700618@nixpkgs.nixlore.dev>
In-Reply-To: <48172@nixpkgs.nixlore.dev>
References: <48172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48172#issuecomment-428700618
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48172&attempt_id=e95bd2b8-6be0-4687-9e8d-9b6eb6dbd9de)

Attempted: cholmod-extra

Partial log (click to expand)
```
chmod 755 /nix/store/5f5wk0b26y9wpq19xsz3g4aa42kf9568-cholmod-extra-1.2.0/lib/libcholmod-extra.so*
chmod 644 /nix/store/5f5wk0b26y9wpq19xsz3g4aa42kf9568-cholmod-extra-1.2.0/include/cholmod_extra*.h
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5f5wk0b26y9wpq19xsz3g4aa42kf9568-cholmod-extra-1.2.0
shrinking /nix/store/5f5wk0b26y9wpq19xsz3g4aa42kf9568-cholmod-extra-1.2.0/lib/libcholmod-extra.so.1.2.0
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5f5wk0b26y9wpq19xsz3g4aa42kf9568-cholmod-extra-1.2.0/lib
patching script interpreter paths in /nix/store/5f5wk0b26y9wpq19xsz3g4aa42kf9568-cholmod-extra-1.2.0
checking for references to /build in /nix/store/5f5wk0b26y9wpq19xsz3g4aa42kf9568-cholmod-extra-1.2.0...
/nix/store/5f5wk0b26y9wpq19xsz3g4aa42kf9568-cholmod-extra-1.2.0
```
