From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] leo-editor: 5.5 -> 5.6
Date: Sun, 18 Feb 2018 23:43:28 +0000
Message-ID: <35152.c366559140@nixpkgs.nixlore.dev>
In-Reply-To: <35152@nixpkgs.nixlore.dev>
References: <35152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35152#issuecomment-366559140
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35152&attempt_id=3d25c6cc-4aa3-40db-ba97-413016388865)

Partial log (click to expand)
```
strip is /nix/store/skd6ix5ipkyhxzq7naylj4digawakl4j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/86gc1gwlxakx5vk0sv2by7l1d2w64s60-leo-editor-5.6/bin
patching script interpreter paths in /nix/store/86gc1gwlxakx5vk0sv2by7l1d2w64s60-leo-editor-5.6
/nix/store/86gc1gwlxakx5vk0sv2by7l1d2w64s60-leo-editor-5.6/share/leo-editor/leo/external/saveleo: interpreter directive changed from "/usr/bin/python" to "/nix/store/p5kryihgrsmhlxhsnr74jsnvjjxqr9gs-python3-3.6.4/bin/python"
/nix/store/86gc1gwlxakx5vk0sv2by7l1d2w64s60-leo-editor-5.6/share/leo-editor/leo/extensions/hooks/pre-commit: interpreter directive changed from "/bin/sh" to "/nix/store/shjmvsnwrlg7rd8m0kzgpygqq4if312z-bash-4.4-p12/bin/sh"
/nix/store/86gc1gwlxakx5vk0sv2by7l1d2w64s60-leo-editor-5.6/share/leo-editor/leo/extensions/hooks/commit-msg: interpreter directive changed from "/bin/sh" to "/nix/store/shjmvsnwrlg7rd8m0kzgpygqq4if312z-bash-4.4-p12/bin/sh"
/nix/store/86gc1gwlxakx5vk0sv2by7l1d2w64s60-leo-editor-5.6/share/leo-editor/leo/scripts/leo: interpreter directive changed from "/usr/bin/env python" to "/nix/store/p5kryihgrsmhlxhsnr74jsnvjjxqr9gs-python3-3.6.4/bin/python"
/nix/store/86gc1gwlxakx5vk0sv2by7l1d2w64s60-leo-editor-5.6/share/leo-editor/launchLeo.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/p5kryihgrsmhlxhsnr74jsnvjjxqr9gs-python3-3.6.4/bin/python"
checking for references to /build in /nix/store/86gc1gwlxakx5vk0sv2by7l1d2w64s60-leo-editor-5.6...
/nix/store/86gc1gwlxakx5vk0sv2by7l1d2w64s60-leo-editor-5.6
```
