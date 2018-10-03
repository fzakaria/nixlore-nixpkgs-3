From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boohu: init at 0.10.0
Date: Wed, 03 Oct 2018 20:55:48 +0000
Message-ID: <47381.c426799428@nixpkgs.nixlore.dev>
In-Reply-To: <47381@nixpkgs.nixlore.dev>
References: <47381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47381#issuecomment-426799428
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47381&attempt_id=f5d61868-a7cf-4d15-b820-db725252d85f)

Attempted: boohu, boohu-ansi

Partial log (click to expand)
```
shrinking /nix/store/sy3f00h68xmikappr9sbnxkz5348b8la-boohu-0.10.0-bin/bin/boohu
cannot find section .dynamic
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sy3f00h68xmikappr9sbnxkz5348b8la-boohu-0.10.0-bin/bin
patching script interpreter paths in /nix/store/sy3f00h68xmikappr9sbnxkz5348b8la-boohu-0.10.0-bin
checking for references to /build in /nix/store/sy3f00h68xmikappr9sbnxkz5348b8la-boohu-0.10.0-bin...
cannot find section .dynamic
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
/nix/store/sy3f00h68xmikappr9sbnxkz5348b8la-boohu-0.10.0-bin
/nix/store/h15xf3k8y8jsi8b5xjvkl66igp5w9v06-boohu-ansi-0.10.0-bin
```
