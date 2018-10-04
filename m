From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elvish: provide the compiled version
Date: Thu, 04 Oct 2018 14:25:17 +0000
Message-ID: <47867.c427039032@nixpkgs.nixlore.dev>
In-Reply-To: <47867@nixpkgs.nixlore.dev>
References: <47867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47867#issuecomment-427039032
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47867&attempt_id=a5cb2e8b-894c-4770-b8a0-dd75c59b1fc2)

Attempted: elvish

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rkn5zbzh8xlragxg36w6gqy1xgs5wsh0-elvish-0.12-bin
shrinking /nix/store/rkn5zbzh8xlragxg36w6gqy1xgs5wsh0-elvish-0.12-bin/bin/elvish
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rkn5zbzh8xlragxg36w6gqy1xgs5wsh0-elvish-0.12-bin/bin
patching script interpreter paths in /nix/store/rkn5zbzh8xlragxg36w6gqy1xgs5wsh0-elvish-0.12-bin
checking for references to /build in /nix/store/rkn5zbzh8xlragxg36w6gqy1xgs5wsh0-elvish-0.12-bin...
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
/nix/store/rkn5zbzh8xlragxg36w6gqy1xgs5wsh0-elvish-0.12-bin
```
