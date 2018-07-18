From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mrtg: 2.17.4 -> 2.17.7
Date: Wed, 18 Jul 2018 17:38:07 +0000
Message-ID: <43750.c406014300@nixpkgs.nixlore.dev>
In-Reply-To: <43750@nixpkgs.nixlore.dev>
References: <43750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43750#issuecomment-406014300
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43750&attempt_id=1cabb1d7-f613-4885-85dd-5ebc17fdc205)

Attempted: mrtg

Partial log (click to expand)
```
mkdir /nix/store/kp1sbq6k9jfybx86dwcxa46bi9h5nc6b-mrtg-2.17.7/share/man/man1
for x in ./doc/*.1; do \
  /nix/store/4biv886kklq2jbx8ca23krwn66kcp53a-coreutils-8.29/bin/install -c -m 644 $x /nix/store/kp1sbq6k9jfybx86dwcxa46bi9h5nc6b-mrtg-2.17.7/share/man/man1; done
post-installation fixup
gzipping man pages under /nix/store/kp1sbq6k9jfybx86dwcxa46bi9h5nc6b-mrtg-2.17.7/share/man/
strip is /nix/store/8axizw5mf6dx7wip65nbkyrmlkhmjhc5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/kp1sbq6k9jfybx86dwcxa46bi9h5nc6b-mrtg-2.17.7/lib  /nix/store/kp1sbq6k9jfybx86dwcxa46bi9h5nc6b-mrtg-2.17.7/bin
patching script interpreter paths in /nix/store/kp1sbq6k9jfybx86dwcxa46bi9h5nc6b-mrtg-2.17.7
/nix/store/kp1sbq6k9jfybx86dwcxa46bi9h5nc6b-mrtg-2.17.7/bin/mrtg-traffic-sum: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/66103yn34knil01sz58z2fk4p2ly8dw3-perl-5.24.4/bin/perl -w"
/nix/store/kp1sbq6k9jfybx86dwcxa46bi9h5nc6b-mrtg-2.17.7
```
