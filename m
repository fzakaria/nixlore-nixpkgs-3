From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ppp: fix build with newer kernel headers
Date: Wed, 28 Mar 2018 23:02:05 +0000
Message-ID: <38002.c377066134@nixpkgs.nixlore.dev>
In-Reply-To: <38002@nixpkgs.nixlore.dev>
References: <38002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38002#issuecomment-377066134
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38002&attempt_id=09a9ec98-cb11-4b4e-9f72-875bb5163d89)

Attempted: ppp

Partial log (click to expand)
```
gzipping man pages under /nix/store/iazx26mfnz002xns1p9di23nmxzbwlvq-ppp-2.4.7/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/iazx26mfnz002xns1p9di23nmxzbwlvq-ppp-2.4.7/lib  /nix/store/iazx26mfnz002xns1p9di23nmxzbwlvq-ppp-2.4.7/bin  /nix/store/iazx26mfnz002xns1p9di23nmxzbwlvq-ppp-2.4.7/sbin
patching script interpreter paths in /nix/store/iazx26mfnz002xns1p9di23nmxzbwlvq-ppp-2.4.7
/nix/store/iazx26mfnz002xns1p9di23nmxzbwlvq-ppp-2.4.7/bin/plog: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/iazx26mfnz002xns1p9di23nmxzbwlvq-ppp-2.4.7/bin/poff: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/iazx26mfnz002xns1p9di23nmxzbwlvq-ppp-2.4.7/bin/pon: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/iazx26mfnz002xns1p9di23nmxzbwlvq-ppp-2.4.7...
moving /nix/store/iazx26mfnz002xns1p9di23nmxzbwlvq-ppp-2.4.7/sbin/* to /nix/store/iazx26mfnz002xns1p9di23nmxzbwlvq-ppp-2.4.7/bin
/nix/store/iazx26mfnz002xns1p9di23nmxzbwlvq-ppp-2.4.7
```
