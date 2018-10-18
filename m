From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] w3m: 20161120 -> 20180125
Date: Thu, 18 Oct 2018 16:41:09 +0000
Message-ID: <48672.c431079551@nixpkgs.nixlore.dev>
In-Reply-To: <48672@nixpkgs.nixlore.dev>
References: <48672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48672#issuecomment-431079551
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48672&attempt_id=f0112c20-13df-4726-99a6-434d52d7accd)

Attempted: w3m

Partial log (click to expand)
```
shrinking /nix/store/xrprlhjjcyzlxcwfass5xb5rjm968gjw-w3m-0.5.3+git20180125/libexec/w3m/w3mimgdisplay
shrinking /nix/store/xrprlhjjcyzlxcwfass5xb5rjm968gjw-w3m-0.5.3+git20180125/libexec/w3m/cgi-bin/w3mhelperpanel
shrinking /nix/store/xrprlhjjcyzlxcwfass5xb5rjm968gjw-w3m-0.5.3+git20180125/libexec/w3m/cgi-bin/w3mbookmark
shrinking /nix/store/xrprlhjjcyzlxcwfass5xb5rjm968gjw-w3m-0.5.3+git20180125/bin/w3m
gzipping man pages under /nix/store/xrprlhjjcyzlxcwfass5xb5rjm968gjw-w3m-0.5.3+git20180125/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xrprlhjjcyzlxcwfass5xb5rjm968gjw-w3m-0.5.3+git20180125/libexec  /nix/store/xrprlhjjcyzlxcwfass5xb5rjm968gjw-w3m-0.5.3+git20180125/bin
patching script interpreter paths in /nix/store/xrprlhjjcyzlxcwfass5xb5rjm968gjw-w3m-0.5.3+git20180125
/nix/store/xrprlhjjcyzlxcwfass5xb5rjm968gjw-w3m-0.5.3+git20180125/libexec/w3m/cgi-bin/w3mdict.cgi: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/xrprlhjjcyzlxcwfass5xb5rjm968gjw-w3m-0.5.3+git20180125...
```
