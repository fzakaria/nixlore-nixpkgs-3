From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kpcli: 3.1 -> 3.2
Date: Tue, 27 Feb 2018 05:12:33 +0000
Message-ID: <35745.c368749788@nixpkgs.nixlore.dev>
In-Reply-To: <35745@nixpkgs.nixlore.dev>
References: <35745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35745#issuecomment-368749788
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35745&attempt_id=1f26f287-4a28-4e09-afc3-45661cf1a11d)

Partial log (click to expand)
```
100   311  100   311    0     0   1061      0 --:--:-- --:--:-- --:--:--  1061
100  192k  100  192k    0     0   202k      0 --:--:-- --:--:-- --:--:-- 1147k
building '/nix/store/d4iypxy0b9sb1arnagad3212bsz8fvx7-kpcli-3.2.drv'...
installing
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/hvr415s2wg0c6idy69fr54wpz9a67ar8-kpcli-3.2/bin
patching script interpreter paths in /nix/store/hvr415s2wg0c6idy69fr54wpz9a67ar8-kpcli-3.2
/nix/store/hvr415s2wg0c6idy69fr54wpz9a67ar8-kpcli-3.2/bin/.kpcli-wrapped: interpreter directive changed from "/usr/bin/perl" to "/nix/store/zdy8xlih8znc7kkgdwhsih504hy8c8w0-perl-5.24.3/bin/perl"
/nix/store/hvr415s2wg0c6idy69fr54wpz9a67ar8-kpcli-3.2
```
