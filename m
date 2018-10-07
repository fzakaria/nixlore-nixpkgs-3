From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nano: 3.0 -> 3.1
Date: Sun, 07 Oct 2018 03:48:47 +0000
Message-ID: <47991.c427623589@nixpkgs.nixlore.dev>
In-Reply-To: <47991@nixpkgs.nixlore.dev>
References: <47991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47991#issuecomment-427623589
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47991&attempt_id=c5377fa3-9771-4276-a427-bd6802429b6e)

Attempted: nano

Partial log (click to expand)
```
shrinking /nix/store/l0m9vc7pkpifgjymw5283lm7s97hhriz-nano-3.1/bin/nano
gzipping man pages under /nix/store/l0m9vc7pkpifgjymw5283lm7s97hhriz-nano-3.1/share/man/
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/l0m9vc7pkpifgjymw5283lm7s97hhriz-nano-3.1/bin
patching script interpreter paths in /nix/store/l0m9vc7pkpifgjymw5283lm7s97hhriz-nano-3.1
checking for references to /build in /nix/store/l0m9vc7pkpifgjymw5283lm7s97hhriz-nano-3.1...
shrinking RPATHs of ELF executables and libraries in /nix/store/9a1k94s5i81a0554pmix8n27h1wxqj95-nano-3.1-info
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/9a1k94s5i81a0554pmix8n27h1wxqj95-nano-3.1-info
checking for references to /build in /nix/store/9a1k94s5i81a0554pmix8n27h1wxqj95-nano-3.1-info...
```
