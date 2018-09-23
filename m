From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphviz: fix CVE-2018-10196
Date: Sun, 23 Sep 2018 18:47:45 +0000
Message-ID: <47229.c423838328@nixpkgs.nixlore.dev>
In-Reply-To: <47229@nixpkgs.nixlore.dev>
References: <47229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47229#issuecomment-423838328
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47229&attempt_id=23c7cf8c-1bd3-4f4c-93c7-7266c5d40ef7)

Attempted: graphviz

Partial log (click to expand)
```
gzipping man pages under /nix/store/mm58zwigx3crn0rlllnm5yzclm7k3pyz-graphviz-2.40.1/share/man/
strip is /nix/store/842p712rvbhidp5bzvd5q9dkjpxrnhid-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mm58zwigx3crn0rlllnm5yzclm7k3pyz-graphviz-2.40.1/lib  /nix/store/mm58zwigx3crn0rlllnm5yzclm7k3pyz-graphviz-2.40.1/bin
patching script interpreter paths in /nix/store/mm58zwigx3crn0rlllnm5yzclm7k3pyz-graphviz-2.40.1
/nix/store/mm58zwigx3crn0rlllnm5yzclm7k3pyz-graphviz-2.40.1/bin/gvmap.sh: interpreter directive changed from "/bin/sh" to "/nix/store/1lgzhz3pk4g6219lrbjhh9bsrkz5cp83-bash-4.4-p23/bin/sh"
/nix/store/mm58zwigx3crn0rlllnm5yzclm7k3pyz-graphviz-2.40.1/bin/dotty: interpreter directive changed from "/bin/sh" to "/nix/store/1lgzhz3pk4g6219lrbjhh9bsrkz5cp83-bash-4.4-p23/bin/sh"
/nix/store/mm58zwigx3crn0rlllnm5yzclm7k3pyz-graphviz-2.40.1/bin/lneato: interpreter directive changed from "/bin/sh" to "/nix/store/1lgzhz3pk4g6219lrbjhh9bsrkz5cp83-bash-4.4-p23/bin/sh"
/nix/store/mm58zwigx3crn0rlllnm5yzclm7k3pyz-graphviz-2.40.1/bin/vimdot: interpreter directive changed from "/bin/sh" to "/nix/store/1lgzhz3pk4g6219lrbjhh9bsrkz5cp83-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/mm58zwigx3crn0rlllnm5yzclm7k3pyz-graphviz-2.40.1...
/nix/store/mm58zwigx3crn0rlllnm5yzclm7k3pyz-graphviz-2.40.1
```
