From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermost: 5.1.0 -> 5.3.0
Date: Tue, 18 Sep 2018 17:28:33 +0000
Message-ID: <46843.c422479652@nixpkgs.nixlore.dev>
In-Reply-To: <46843@nixpkgs.nixlore.dev>
References: <46843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46843#issuecomment-422479652
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46843&attempt_id=c7aebe1f-36ca-42f0-9a17-54fed7635c12)

Attempted: mattermost

Partial log (click to expand)
```
shrinking /nix/store/pfnba1mf5wipv5r36vwhz76s7lrq021s-mattermost-server-5.3.0-bin/bin/mattermost
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pfnba1mf5wipv5r36vwhz76s7lrq021s-mattermost-server-5.3.0-bin/bin
patching script interpreter paths in /nix/store/pfnba1mf5wipv5r36vwhz76s7lrq021s-mattermost-server-5.3.0-bin
checking for references to /build in /nix/store/pfnba1mf5wipv5r36vwhz76s7lrq021s-mattermost-server-5.3.0-bin...
cannot find section .dynamic
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
building '/nix/store/4458y0ssq4bkkwbqhr50mfzjvhbigj6j-mattermost-5.3.0.drv'...
created 6 symlinks in user environment
/nix/store/byikbsgxq0db7sl1n0xmkbhnvipl8jyy-mattermost-5.3.0
```
