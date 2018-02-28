From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nsd: 4.1.19 -> 4.1.20
Date: Wed, 28 Feb 2018 07:53:30 +0000
Message-ID: <35925.c369151114@nixpkgs.nixlore.dev>
In-Reply-To: <35925@nixpkgs.nixlore.dev>
References: <35925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35925#issuecomment-369151114
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35925&attempt_id=4c95cdb1-ffcd-4040-8a9f-58c5c3fdd9b5)

Partial log (click to expand)
```
shrinking /nix/store/426hxf4i7ynbcg5zdc3r2zgk8l5rrfal-nsd-4.1.20/sbin/nsd-checkconf
shrinking /nix/store/426hxf4i7ynbcg5zdc3r2zgk8l5rrfal-nsd-4.1.20/sbin/nsd
gzipping man pages under /nix/store/426hxf4i7ynbcg5zdc3r2zgk8l5rrfal-nsd-4.1.20/share/man/
strip is /nix/store/viv0il4zpdqj4p7yamwbmn2k9pb8dcnv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/426hxf4i7ynbcg5zdc3r2zgk8l5rrfal-nsd-4.1.20/sbin
patching script interpreter paths in /nix/store/426hxf4i7ynbcg5zdc3r2zgk8l5rrfal-nsd-4.1.20
/nix/store/426hxf4i7ynbcg5zdc3r2zgk8l5rrfal-nsd-4.1.20/sbin/nsd-control-setup: interpreter directive changed from "/bin/sh" to "/nix/store/xb5jmm0qvf472sa1v2s4aqakfr7lrw33-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/426hxf4i7ynbcg5zdc3r2zgk8l5rrfal-nsd-4.1.20...
moving /nix/store/426hxf4i7ynbcg5zdc3r2zgk8l5rrfal-nsd-4.1.20/sbin/* to /nix/store/426hxf4i7ynbcg5zdc3r2zgk8l5rrfal-nsd-4.1.20/bin
/nix/store/426hxf4i7ynbcg5zdc3r2zgk8l5rrfal-nsd-4.1.20
```
