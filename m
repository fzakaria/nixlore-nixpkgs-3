From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark-gtk: 2.4.5 -> 2.4.6
Date: Fri, 06 Apr 2018 17:20:55 +0000
Message-ID: <38498.c379319758@nixpkgs.nixlore.dev>
In-Reply-To: <38498@nixpkgs.nixlore.dev>
References: <38498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38498#issuecomment-379319758
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38498&attempt_id=362b7bec-6298-4b5c-b6a8-959b93b5aa28)

Attempted: wireshark-qt, wireshark-cli

Partial log (click to expand)
```
shrinking /nix/store/wj2ncbc08sb1g8m2dy4jc83ini7k2b79-wireshark-qt-2.4.6/bin/tshark
shrinking /nix/store/wj2ncbc08sb1g8m2dy4jc83ini7k2b79-wireshark-qt-2.4.6/bin/wireshark
gzipping man pages under /nix/store/wj2ncbc08sb1g8m2dy4jc83ini7k2b79-wireshark-qt-2.4.6/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/wj2ncbc08sb1g8m2dy4jc83ini7k2b79-wireshark-qt-2.4.6/lib  /nix/store/wj2ncbc08sb1g8m2dy4jc83ini7k2b79-wireshark-qt-2.4.6/bin
patching script interpreter paths in /nix/store/wj2ncbc08sb1g8m2dy4jc83ini7k2b79-wireshark-qt-2.4.6
checking for references to /build in /nix/store/wj2ncbc08sb1g8m2dy4jc83ini7k2b79-wireshark-qt-2.4.6...
postPatchMkspecs
/nix/store/wj2ncbc08sb1g8m2dy4jc83ini7k2b79-wireshark-qt-2.4.6
/nix/store/s9k24r6hljr5ip7s4l8sr5pfvb8ik913-wireshark-cli-2.4.6
```
