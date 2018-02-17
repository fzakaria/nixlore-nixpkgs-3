From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lambdabot: add Hoogle
Date: Sat, 17 Feb 2018 07:25:27 +0000
Message-ID: <34450.c366423520@nixpkgs.nixlore.dev>
In-Reply-To: <34450@nixpkgs.nixlore.dev>
References: <34450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34450#issuecomment-366423520
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34450&attempt_id=6a55ee78-ab0f-4a9a-8002-d9d4764072c6)

Partial log (click to expand)
```
the system search path.
post-installation fixup
strip is /nix/store/v8ifq0hapblpr2z0hx4wvwg02w4aczqy-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/06sma4qlyg62d6vb7jqjr7vdz8665snz-lambdabot-5.1.0.1/lib  /nix/store/06sma4qlyg62d6vb7jqjr7vdz8665snz-lambdabot-5.1.0.1/bin
patching script interpreter paths in /nix/store/06sma4qlyg62d6vb7jqjr7vdz8665snz-lambdabot-5.1.0.1
strip is /nix/store/v8ifq0hapblpr2z0hx4wvwg02w4aczqy-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/b5qy2ycd9v4s5pclfy8dwvjzkflx866m-lambdabot-5.1.0.1-data
strip is /nix/store/v8ifq0hapblpr2z0hx4wvwg02w4aczqy-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/cbxahlygn18sq26c9dsdaaw0np0zfd44-lambdabot-5.1.0.1-doc
/nix/store/06sma4qlyg62d6vb7jqjr7vdz8665snz-lambdabot-5.1.0.1
```
