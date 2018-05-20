From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pciutils: build with dns query support
Date: Sun, 20 May 2018 11:38:53 +0000
Message-ID: <40796.c390474713@nixpkgs.nixlore.dev>
In-Reply-To: <40796@nixpkgs.nixlore.dev>
References: <40796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40796#issuecomment-390474713
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40796&attempt_id=2d259f19-4b2a-4247-8ae3-1e31cd387970)

Attempted: pciutils

Partial log (click to expand)
```
shrinking /nix/store/60fs46wk0a5qpp2w9y76zpjga43q9iyk-pciutils-3.5.6/sbin/setpci
shrinking /nix/store/60fs46wk0a5qpp2w9y76zpjga43q9iyk-pciutils-3.5.6/sbin/lspci
shrinking /nix/store/60fs46wk0a5qpp2w9y76zpjga43q9iyk-pciutils-3.5.6/lib/libpci.so.3.5.6
gzipping man pages under /nix/store/60fs46wk0a5qpp2w9y76zpjga43q9iyk-pciutils-3.5.6/share/man/
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/60fs46wk0a5qpp2w9y76zpjga43q9iyk-pciutils-3.5.6/lib  /nix/store/60fs46wk0a5qpp2w9y76zpjga43q9iyk-pciutils-3.5.6/sbin
patching script interpreter paths in /nix/store/60fs46wk0a5qpp2w9y76zpjga43q9iyk-pciutils-3.5.6
checking for references to /build in /nix/store/60fs46wk0a5qpp2w9y76zpjga43q9iyk-pciutils-3.5.6...
moving /nix/store/60fs46wk0a5qpp2w9y76zpjga43q9iyk-pciutils-3.5.6/sbin/* to /nix/store/60fs46wk0a5qpp2w9y76zpjga43q9iyk-pciutils-3.5.6/bin
/nix/store/60fs46wk0a5qpp2w9y76zpjga43q9iyk-pciutils-3.5.6
```
