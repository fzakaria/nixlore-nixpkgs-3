From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eccodes: 2.8.0 -> 2.8.2
Date: Fri, 17 Aug 2018 12:21:28 +0000
Message-ID: <45251.c413848624@nixpkgs.nixlore.dev>
In-Reply-To: <45251@nixpkgs.nixlore.dev>
References: <45251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45251#issuecomment-413848624
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45251&attempt_id=3db84444-3d37-4935-87e3-21ee5d6d1755)

Attempted: eccodes

Partial log (click to expand)
```
shrinking /nix/store/862vvly67192kb0czr0gagrm5rg78lnj-eccodes-2.8.2/bin/codes_count
shrinking /nix/store/862vvly67192kb0czr0gagrm5rg78lnj-eccodes-2.8.2/bin/codes_info
shrinking /nix/store/862vvly67192kb0czr0gagrm5rg78lnj-eccodes-2.8.2/lib/libeccodes_f90.so
shrinking /nix/store/862vvly67192kb0czr0gagrm5rg78lnj-eccodes-2.8.2/lib/libeccodes.so
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/862vvly67192kb0czr0gagrm5rg78lnj-eccodes-2.8.2/lib  /nix/store/862vvly67192kb0czr0gagrm5rg78lnj-eccodes-2.8.2/bin
patching script interpreter paths in /nix/store/862vvly67192kb0czr0gagrm5rg78lnj-eccodes-2.8.2
/nix/store/862vvly67192kb0czr0gagrm5rg78lnj-eccodes-2.8.2/bin/bufr_filter: interpreter directive changed from "/bin/sh" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/862vvly67192kb0czr0gagrm5rg78lnj-eccodes-2.8.2...
/nix/store/862vvly67192kb0czr0gagrm5rg78lnj-eccodes-2.8.2
```
