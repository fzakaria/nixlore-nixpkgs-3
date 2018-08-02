From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lbdb: 0.46 -> 0.47
Date: Thu, 02 Aug 2018 20:15:35 +0000
Message-ID: <44376.c410053995@nixpkgs.nixlore.dev>
In-Reply-To: <44376@nixpkgs.nixlore.dev>
References: <44376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44376#issuecomment-410053995
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44376&attempt_id=e5a7c5b8-505a-45a1-9aaf-afc9a887fca3)

Attempted: lbdb

Partial log (click to expand)
```
fi
if [ "" != "" ]; then \
        /nix/store/gv40kn2pfzwmqzwlinl18qr3464xs83m-coreutils-8.29/bin/install -c -m 755 tac /nix/store/vfns78x83k8jg2ivppjyli2ya6khfv65-lbdb-0.47/lib/tac; \
fi
post-installation fixup
gzipping man pages under /nix/store/vfns78x83k8jg2ivppjyli2ya6khfv65-lbdb-0.47/share/man/
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/vfns78x83k8jg2ivppjyli2ya6khfv65-lbdb-0.47/lib  /nix/store/vfns78x83k8jg2ivppjyli2ya6khfv65-lbdb-0.47/bin
patching script interpreter paths in /nix/store/vfns78x83k8jg2ivppjyli2ya6khfv65-lbdb-0.47
/nix/store/vfns78x83k8jg2ivppjyli2ya6khfv65-lbdb-0.47
```
