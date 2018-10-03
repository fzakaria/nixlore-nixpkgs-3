From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strongswan: 5.6.3 -> 5.7.1
Date: Wed, 03 Oct 2018 09:08:16 +0000
Message-ID: <47721.c426564483@nixpkgs.nixlore.dev>
In-Reply-To: <47721@nixpkgs.nixlore.dev>
References: <47721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47721#issuecomment-426564483
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47721&attempt_id=eee592a4-fd57-4561-8490-95c3770e26b8)

Attempted: strongswan

Partial log (click to expand)
```
post-installation fixup
gzipping man pages under /nix/store/19j2l9vhn2cg3zmd4nbgs9grc8hjh16i-strongswan-5.7.1/share/man/
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/19j2l9vhn2cg3zmd4nbgs9grc8hjh16i-strongswan-5.7.1/lib  /nix/store/19j2l9vhn2cg3zmd4nbgs9grc8hjh16i-strongswan-5.7.1/libexec  /nix/store/19j2l9vhn2cg3zmd4nbgs9grc8hjh16i-strongswan-5.7.1/bin  /nix/store/19j2l9vhn2cg3zmd4nbgs9grc8hjh16i-strongswan-5.7.1/sbin
patching script interpreter paths in /nix/store/19j2l9vhn2cg3zmd4nbgs9grc8hjh16i-strongswan-5.7.1
/nix/store/19j2l9vhn2cg3zmd4nbgs9grc8hjh16i-strongswan-5.7.1/sbin/ipsec: interpreter directive changed from " /bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
/nix/store/19j2l9vhn2cg3zmd4nbgs9grc8hjh16i-strongswan-5.7.1/libexec/ipsec/_updown: interpreter directive changed from "/bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/19j2l9vhn2cg3zmd4nbgs9grc8hjh16i-strongswan-5.7.1...
moving /nix/store/19j2l9vhn2cg3zmd4nbgs9grc8hjh16i-strongswan-5.7.1/sbin/* to /nix/store/19j2l9vhn2cg3zmd4nbgs9grc8hjh16i-strongswan-5.7.1/bin
/nix/store/19j2l9vhn2cg3zmd4nbgs9grc8hjh16i-strongswan-5.7.1
```
