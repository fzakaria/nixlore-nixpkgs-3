From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nsd: 4.1.24 -> 4.1.25
Date: Wed, 03 Oct 2018 13:16:02 +0000
Message-ID: <47755.c426633252@nixpkgs.nixlore.dev>
In-Reply-To: <47755@nixpkgs.nixlore.dev>
References: <47755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47755#issuecomment-426633252
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47755&attempt_id=b19ac521-2ae4-423c-be36-4e243f2d85e2)

Attempted: nsd

Partial log (click to expand)
```
shrinking /nix/store/wiywmw1848w4v4b72sihvq9wx3ir2kbg-nsd-4.1.25/sbin/nsd-checkconf
shrinking /nix/store/wiywmw1848w4v4b72sihvq9wx3ir2kbg-nsd-4.1.25/sbin/nsd
gzipping man pages under /nix/store/wiywmw1848w4v4b72sihvq9wx3ir2kbg-nsd-4.1.25/share/man/
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wiywmw1848w4v4b72sihvq9wx3ir2kbg-nsd-4.1.25/sbin
patching script interpreter paths in /nix/store/wiywmw1848w4v4b72sihvq9wx3ir2kbg-nsd-4.1.25
/nix/store/wiywmw1848w4v4b72sihvq9wx3ir2kbg-nsd-4.1.25/sbin/nsd-control-setup: interpreter directive changed from "/bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/wiywmw1848w4v4b72sihvq9wx3ir2kbg-nsd-4.1.25...
moving /nix/store/wiywmw1848w4v4b72sihvq9wx3ir2kbg-nsd-4.1.25/sbin/* to /nix/store/wiywmw1848w4v4b72sihvq9wx3ir2kbg-nsd-4.1.25/bin
/nix/store/wiywmw1848w4v4b72sihvq9wx3ir2kbg-nsd-4.1.25
```
