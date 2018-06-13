From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yq: 2.5.0 -> 2.6.0
Date: Wed, 13 Jun 2018 15:17:53 +0000
Message-ID: <41926.c396975849@nixpkgs.nixlore.dev>
In-Reply-To: <41926@nixpkgs.nixlore.dev>
References: <41926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41926#issuecomment-396975849
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41926&attempt_id=12ed8b76-76d7-4765-9d95-b02ceeb6491f)

Attempted: yq

Partial log (click to expand)
```
  Consider adding this directory to PATH or, if you prefer to suppress this warning, use --no-warn-script-location.
Successfully installed yq-2.6.0
/private/tmp/nix-build-yq-2.6.0.drv-0/yq-2.6.0
post-installation fixup
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/vqkzjncwmsmry49wh7yd1fdgv9nv9lny-yq-2.6.0/lib  /nix/store/vqkzjncwmsmry49wh7yd1fdgv9nv9lny-yq-2.6.0/bin
patching script interpreter paths in /nix/store/vqkzjncwmsmry49wh7yd1fdgv9nv9lny-yq-2.6.0
wrapping `/nix/store/vqkzjncwmsmry49wh7yd1fdgv9nv9lny-yq-2.6.0/bin/yq'...
wrapping `/nix/store/vqkzjncwmsmry49wh7yd1fdgv9nv9lny-yq-2.6.0/bin/xq'...
/nix/store/vqkzjncwmsmry49wh7yd1fdgv9nv9lny-yq-2.6.0
```
