From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocp-index: 1.1.6 -> 1.1.7
Date: Tue, 13 Nov 2018 09:30:08 +0000
Message-ID: <50298.c438197333@nixpkgs.nixlore.dev>
In-Reply-To: <50298@nixpkgs.nixlore.dev>
References: <50298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50298#issuecomment-438197333
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50298&attempt_id=a71180f5-9cbd-4ba5-a46d-df1885597772)

Attempted: ocamlPackages_latest.ocp-index, ocaml-top

Partial log (click to expand)
```
shrinking /nix/store/8lqq295xyc2g3l9821aq8qgn5a6l3kvn-ocaml4.07.1-ocp-index-1.1.7/bin/ocp-index
shrinking /nix/store/8lqq295xyc2g3l9821aq8qgn5a6l3kvn-ocaml4.07.1-ocp-index-1.1.7/bin/ocp-grep
shrinking /nix/store/8lqq295xyc2g3l9821aq8qgn5a6l3kvn-ocaml4.07.1-ocp-index-1.1.7/lib/ocaml/4.07.1/site-lib/ocp-index/lib/indexLib.cmxs
gzipping man pages under /nix/store/8lqq295xyc2g3l9821aq8qgn5a6l3kvn-ocaml4.07.1-ocp-index-1.1.7/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8lqq295xyc2g3l9821aq8qgn5a6l3kvn-ocaml4.07.1-ocp-index-1.1.7/lib  /nix/store/8lqq295xyc2g3l9821aq8qgn5a6l3kvn-ocaml4.07.1-ocp-index-1.1.7/bin
patching script interpreter paths in /nix/store/8lqq295xyc2g3l9821aq8qgn5a6l3kvn-ocaml4.07.1-ocp-index-1.1.7
checking for references to /build in /nix/store/8lqq295xyc2g3l9821aq8qgn5a6l3kvn-ocaml4.07.1-ocp-index-1.1.7...
/nix/store/8lqq295xyc2g3l9821aq8qgn5a6l3kvn-ocaml4.07.1-ocp-index-1.1.7
/nix/store/84x669ciag6w9xkrc1y455hz2iypksgf-ocaml4.06.1-ocaml-top-1.1.5
```
