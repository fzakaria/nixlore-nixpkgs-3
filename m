From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weechat: 2.2 -> 2.3
Date: Thu, 25 Oct 2018 13:41:16 +0000
Message-ID: <49097.c433055425@nixpkgs.nixlore.dev>
In-Reply-To: <49097@nixpkgs.nixlore.dev>
References: <49097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49097#issuecomment-433055425
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49097&attempt_id=518e2eaa-7b2e-4204-a7cc-18318130e4c0)

Attempted: weechat

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/v9g2gjxv1zj1qkyl507jf4ba4ljpfbsf-weechat-2.3-lua
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ragprfdi7f2llk11lc67fpww1ch1lvyp-weechat-2.3-python/lib
patching script interpreter paths in /nix/store/ragprfdi7f2llk11lc67fpww1ch1lvyp-weechat-2.3-python
building '/nix/store/gsav5mx1i9d4mlip4hcsywqw2z43l1xz-weechat-plugins.drv'...
building '/nix/store/v44ld0wgzhpnjhzqk4igf9g33pa3jmah-weechat-headless.drv'...
building '/nix/store/ipqlip4j45f7yk88wg5bb6j3i0vcs2cd-weechat.drv'...
building '/nix/store/lxwq7d5xgpv079y7r7b03c6gh0bllfm0-weechat-bin-env-2.3.drv'...
created 2 symlinks in user environment
/nix/store/8ahqmi070y8n8k2jkivxcwgnpysbvc0q-weechat-bin-env-2.3
```
