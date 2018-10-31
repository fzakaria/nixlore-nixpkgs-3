From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] HybridReverb2: init at 2.1.1
Date: Wed, 31 Oct 2018 17:28:55 +0000
Message-ID: <49080.c434777326@nixpkgs.nixlore.dev>
In-Reply-To: <49080@nixpkgs.nixlore.dev>
References: <49080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49080#issuecomment-434777326
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49080&attempt_id=540d682f-8c16-450b-a564-497a58621db8)

Attempted: hybridreverb2

Partial log (click to expand)
```
-- Installing: /nix/store/jxjh21k5v10vf4nwmi9yjzmkx1f9ghkf-HybridReverb2-2.1.1/share/applications/hybridreverb2.desktop
-- Installing: /nix/store/jxjh21k5v10vf4nwmi9yjzmkx1f9ghkf-HybridReverb2-2.1.1/share/pixmaps/HybridReverb2.png
-- Installing: /nix/store/jxjh21k5v10vf4nwmi9yjzmkx1f9ghkf-HybridReverb2-2.1.1/share/icons/hicolor/32x32/apps/HybridReverb2.png
-- Installing: /nix/store/jxjh21k5v10vf4nwmi9yjzmkx1f9ghkf-HybridReverb2-2.1.1/share/icons/hicolor/96x96/apps/HybridReverb2.png
-- Installing: /nix/store/jxjh21k5v10vf4nwmi9yjzmkx1f9ghkf-HybridReverb2-2.1.1/share/man/man1/hybridreverb2.1
-- Installing: /nix/store/jxjh21k5v10vf4nwmi9yjzmkx1f9ghkf-HybridReverb2-2.1.1/share/man/fr/man1/hybridreverb2.1
cp: missing destination file operand after '/nix/store/jxjh21k5v10vf4nwmi9yjzmkx1f9ghkf-HybridReverb2-2.1.1/share/HybridReverb2/'
Try 'cp --help' for more information.
builder for '/nix/store/nwjpmwkmps60ybznmcczbigl2blk80xs-HybridReverb2-2.1.1.drv' failed with exit code 1
error: build of '/nix/store/nwjpmwkmps60ybznmcczbigl2blk80xs-HybridReverb2-2.1.1.drv' failed
```
