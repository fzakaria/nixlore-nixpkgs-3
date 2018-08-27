From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mandoc: 1.13.4 -> 1.14.4
Date: Mon, 27 Aug 2018 07:08:47 +0000
Message-ID: <45642.c416135287@nixpkgs.nixlore.dev>
In-Reply-To: <45642@nixpkgs.nixlore.dev>
References: <45642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45642#issuecomment-416135287
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45642&attempt_id=c09daafa-fb95-408b-ba84-d9445ddce71e)

Attempted: mandoc

Partial log (click to expand)
```
install -m 0444 makewhatis.8 \
        /nix/store/42xxpcrn7ql7sp76zzvahk1gdhgw69la-mandoc-1.14.4/man/man8/makewhatis.8
post-installation fixup
moving /nix/store/42xxpcrn7ql7sp76zzvahk1gdhgw69la-mandoc-1.14.4/man to /nix/store/42xxpcrn7ql7sp76zzvahk1gdhgw69la-mandoc-1.14.4/share/man
gzipping man pages under /nix/store/42xxpcrn7ql7sp76zzvahk1gdhgw69la-mandoc-1.14.4/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/42xxpcrn7ql7sp76zzvahk1gdhgw69la-mandoc-1.14.4/bin  /nix/store/42xxpcrn7ql7sp76zzvahk1gdhgw69la-mandoc-1.14.4/sbin
patching script interpreter paths in /nix/store/42xxpcrn7ql7sp76zzvahk1gdhgw69la-mandoc-1.14.4
moving /nix/store/42xxpcrn7ql7sp76zzvahk1gdhgw69la-mandoc-1.14.4/sbin/* to /nix/store/42xxpcrn7ql7sp76zzvahk1gdhgw69la-mandoc-1.14.4/bin
/nix/store/42xxpcrn7ql7sp76zzvahk1gdhgw69la-mandoc-1.14.4
```
