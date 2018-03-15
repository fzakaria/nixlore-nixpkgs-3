From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whois: fix darwin build
Date: Thu, 15 Mar 2018 04:15:32 +0000
Message-ID: <37062.c373255519@nixpkgs.nixlore.dev>
In-Reply-To: <37062@nixpkgs.nixlore.dev>
References: <37062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37062#issuecomment-373255519
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37062&attempt_id=8c071f87-896f-4646-ba2b-9bd1a35155f8)

Attempted: whois

Partial log (click to expand)
```
install -m 0644 whois.conf.5 /nix/store/xcz6hixbbn05gmi7s5w2xzncqx26739l-whois-5.3.0/share/man/man5/
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xcz6hixbbn05gmi7s5w2xzncqx26739l-whois-5.3.0
shrinking /nix/store/xcz6hixbbn05gmi7s5w2xzncqx26739l-whois-5.3.0/bin/whois
gzipping man pages under /nix/store/xcz6hixbbn05gmi7s5w2xzncqx26739l-whois-5.3.0/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/xcz6hixbbn05gmi7s5w2xzncqx26739l-whois-5.3.0/bin
patching script interpreter paths in /nix/store/xcz6hixbbn05gmi7s5w2xzncqx26739l-whois-5.3.0
checking for references to /build in /nix/store/xcz6hixbbn05gmi7s5w2xzncqx26739l-whois-5.3.0...
/nix/store/xcz6hixbbn05gmi7s5w2xzncqx26739l-whois-5.3.0
```
