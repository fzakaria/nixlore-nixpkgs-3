From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssr: fix build
Date: Mon, 12 Mar 2018 23:42:49 +0000
Message-ID: <36830.c372498702@nixpkgs.nixlore.dev>
In-Reply-To: <36830@nixpkgs.nixlore.dev>
References: <36830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36830#issuecomment-372498702
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36830&attempt_id=2fa2155b-ec15-41e0-b96f-e28743b053de)

Attempted: ssr

Partial log (click to expand)
```
shrinking /nix/store/8gsgz2ql947db9cwk7arnafgd85rn18h-soundscape-renderer-unstable-2016-11-03/bin/ssr-brs
shrinking /nix/store/8gsgz2ql947db9cwk7arnafgd85rn18h-soundscape-renderer-unstable-2016-11-03/bin/ssr-generic
shrinking /nix/store/8gsgz2ql947db9cwk7arnafgd85rn18h-soundscape-renderer-unstable-2016-11-03/bin/ssr-nfc-hoa
gzipping man pages under /nix/store/8gsgz2ql947db9cwk7arnafgd85rn18h-soundscape-renderer-unstable-2016-11-03/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/8gsgz2ql947db9cwk7arnafgd85rn18h-soundscape-renderer-unstable-2016-11-03/bin 
patching script interpreter paths in /nix/store/8gsgz2ql947db9cwk7arnafgd85rn18h-soundscape-renderer-unstable-2016-11-03
/nix/store/8gsgz2ql947db9cwk7arnafgd85rn18h-soundscape-renderer-unstable-2016-11-03/bin/ssr: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-soundscape-renderer-unstable-2016-11-03.drv-0 in /nix/store/8gsgz2ql947db9cwk7arnafgd85rn18h-soundscape-renderer-unstable-2016-11-03...
/nix/store/8gsgz2ql947db9cwk7arnafgd85rn18h-soundscape-renderer-unstable-2016-11-03
```
