From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pioneers: 0.12.3 -> 15.4
Date: Wed, 28 Feb 2018 03:15:01 +0000
Message-ID: <35967.c369107555@nixpkgs.nixlore.dev>
In-Reply-To: <35967@nixpkgs.nixlore.dev>
References: <35967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35967#issuecomment-369107555
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35967&attempt_id=d3e71ab3-b6b4-43c4-ab63-f3cbe81bda55)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/524fd6bk2g3158rgmsc460p1ml0cqzlm-pioneers-15.4
shrinking /nix/store/524fd6bk2g3158rgmsc460p1ml0cqzlm-pioneers-15.4/bin/pioneersai
shrinking /nix/store/524fd6bk2g3158rgmsc460p1ml0cqzlm-pioneers-15.4/bin/pioneers-server-console
shrinking /nix/store/524fd6bk2g3158rgmsc460p1ml0cqzlm-pioneers-15.4/bin/pioneers-metaserver
gzipping man pages under /nix/store/524fd6bk2g3158rgmsc460p1ml0cqzlm-pioneers-15.4/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/524fd6bk2g3158rgmsc460p1ml0cqzlm-pioneers-15.4/bin 
patching script interpreter paths in /nix/store/524fd6bk2g3158rgmsc460p1ml0cqzlm-pioneers-15.4
checking for references to /tmp/nix-build-pioneers-15.4.drv-0 in /nix/store/524fd6bk2g3158rgmsc460p1ml0cqzlm-pioneers-15.4...
/nix/store/524fd6bk2g3158rgmsc460p1ml0cqzlm-pioneers-15.4
```
