From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nbd: add which to buildInputs
Date: Fri, 14 Sep 2018 13:12:42 +0000
Message-ID: <46635.c421353973@nixpkgs.nixlore.dev>
In-Reply-To: <46635@nixpkgs.nixlore.dev>
References: <46635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46635#issuecomment-421353973
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46635&attempt_id=b22821c5-36e7-485d-9d5f-fa19072ac0f5)

Attempted: nbd

Partial log (click to expand)
```
shrinking /nix/store/1ijrpqfyg2qff78srkgvvp9zgh0liapn-nbd-3.18/sbin/nbd-client
shrinking /nix/store/1ijrpqfyg2qff78srkgvvp9zgh0liapn-nbd-3.18/bin/nbd-server
shrinking /nix/store/1ijrpqfyg2qff78srkgvvp9zgh0liapn-nbd-3.18/bin/nbd-trdump
gzipping man pages under /nix/store/1ijrpqfyg2qff78srkgvvp9zgh0liapn-nbd-3.18/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1ijrpqfyg2qff78srkgvvp9zgh0liapn-nbd-3.18/bin  /nix/store/1ijrpqfyg2qff78srkgvvp9zgh0liapn-nbd-3.18/sbin
patching script interpreter paths in /nix/store/1ijrpqfyg2qff78srkgvvp9zgh0liapn-nbd-3.18
checking for references to /build in /nix/store/1ijrpqfyg2qff78srkgvvp9zgh0liapn-nbd-3.18...
moving /nix/store/1ijrpqfyg2qff78srkgvvp9zgh0liapn-nbd-3.18/sbin/* to /nix/store/1ijrpqfyg2qff78srkgvvp9zgh0liapn-nbd-3.18/bin
/nix/store/1ijrpqfyg2qff78srkgvvp9zgh0liapn-nbd-3.18
```
