From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] augeas: 1.10.0 -> 1.10.1
Date: Tue, 06 Feb 2018 15:14:00 +0000
Message-ID: <34665.c363452707@nixpkgs.nixlore.dev>
In-Reply-To: <34665@nixpkgs.nixlore.dev>
References: <34665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34665#issuecomment-363452707
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34665&attempt_id=69fa48ee-ae19-44c7-b1dc-bccf8c45a6dc)

Partial log (click to expand)
```
shrinking /nix/store/8km1rz452p5ljy82zqc0kvsna4yza5gy-augeas-1.10.1/bin/fadot
shrinking /nix/store/8km1rz452p5ljy82zqc0kvsna4yza5gy-augeas-1.10.1/bin/augtool
shrinking /nix/store/8km1rz452p5ljy82zqc0kvsna4yza5gy-augeas-1.10.1/lib/libfa.so.1.5.1
shrinking /nix/store/8km1rz452p5ljy82zqc0kvsna4yza5gy-augeas-1.10.1/lib/libaugeas.so.0.24.0
gzipping man pages under /nix/store/8km1rz452p5ljy82zqc0kvsna4yza5gy-augeas-1.10.1/share/man/
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/8km1rz452p5ljy82zqc0kvsna4yza5gy-augeas-1.10.1/lib  /nix/store/8km1rz452p5ljy82zqc0kvsna4yza5gy-augeas-1.10.1/bin 
patching script interpreter paths in /nix/store/8km1rz452p5ljy82zqc0kvsna4yza5gy-augeas-1.10.1
checking for references to /tmp/nix-build-augeas-1.10.1.drv-0 in /nix/store/8km1rz452p5ljy82zqc0kvsna4yza5gy-augeas-1.10.1...
/nix/store/8km1rz452p5ljy82zqc0kvsna4yza5gy-augeas-1.10.1
```
