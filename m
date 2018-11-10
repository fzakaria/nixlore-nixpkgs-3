From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autofs5: 5.1.4 -> 5.1.5
Date: Sat, 10 Nov 2018 18:49:44 +0000
Message-ID: <50184.c437609318@nixpkgs.nixlore.dev>
In-Reply-To: <50184@nixpkgs.nixlore.dev>
References: <50184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50184#issuecomment-437609318
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50184&attempt_id=3858d939-ee1c-42cd-8eae-780f67c60c90)

Attempted: autofs5

Partial log (click to expand)
```
shrinking /nix/store/yp2apdynq9c5gw5kfiip4wm2kkav616v-autofs-5.1.5/lib/autofs/lookup_multi.so
shrinking /nix/store/yp2apdynq9c5gw5kfiip4wm2kkav616v-autofs-5.1.5/lib/autofs/lookup_userhome.so
shrinking /nix/store/yp2apdynq9c5gw5kfiip4wm2kkav616v-autofs-5.1.5/lib/autofs/lookup_program.so
shrinking /nix/store/yp2apdynq9c5gw5kfiip4wm2kkav616v-autofs-5.1.5/lib/autofs/lookup_file.so
shrinking /nix/store/yp2apdynq9c5gw5kfiip4wm2kkav616v-autofs-5.1.5/sbin/automount
gzipping man pages under /nix/store/yp2apdynq9c5gw5kfiip4wm2kkav616v-autofs-5.1.5/share/man/
patching script interpreter paths in /nix/store/yp2apdynq9c5gw5kfiip4wm2kkav616v-autofs-5.1.5
checking for references to /build in /nix/store/yp2apdynq9c5gw5kfiip4wm2kkav616v-autofs-5.1.5...
moving /nix/store/yp2apdynq9c5gw5kfiip4wm2kkav616v-autofs-5.1.5/sbin/* to /nix/store/yp2apdynq9c5gw5kfiip4wm2kkav616v-autofs-5.1.5/bin
/nix/store/yp2apdynq9c5gw5kfiip4wm2kkav616v-autofs-5.1.5
```
