From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 18.09: kubernetes: 1.10.5 -> 1.11.3
Date: Thu, 13 Sep 2018 09:58:50 +0000
Message-ID: <46598.c420952318@nixpkgs.nixlore.dev>
In-Reply-To: <46598@nixpkgs.nixlore.dev>
References: <46598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46598#issuecomment-420952318
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46598&attempt_id=b4df77dc-c538-4884-a27e-6dd9cf28d11b)

Attempted: kubernetes

Partial log (click to expand)
```
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/a0mlb2z42znh87grpjz52bmm64bkagsq-kubernetes-1.11.3/bin
patching script interpreter paths in /nix/store/a0mlb2z42znh87grpjz52bmm64bkagsq-kubernetes-1.11.3
gzipping man pages under /nix/store/gr6fpjc6mkv4jy4g51dmm35kbr0vv9rn-kubernetes-1.11.3-man/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/gr6fpjc6mkv4jy4g51dmm35kbr0vv9rn-kubernetes-1.11.3-man
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/xwsw1i6ipp7nzaq76zi3azzza4s7m1dc-kubernetes-1.11.3-pause/bin
patching script interpreter paths in /nix/store/xwsw1i6ipp7nzaq76zi3azzza4s7m1dc-kubernetes-1.11.3-pause
/nix/store/a0mlb2z42znh87grpjz52bmm64bkagsq-kubernetes-1.11.3
```
