From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neomutt: 20180223 -> 20180323
Date: Mon, 26 Mar 2018 01:57:13 +0000
Message-ID: <37833.c376025090@nixpkgs.nixlore.dev>
In-Reply-To: <37833@nixpkgs.nixlore.dev>
References: <37833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37833#issuecomment-376025090
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37833&attempt_id=aa06d507-a058-4079-9526-a394058b192c)

Attempted: neomutt

Partial log (click to expand)
```
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/74g3j5i29i8pd2h1h97j8zk62bp8pfib-neomutt-20180323/libexec  /nix/store/74g3j5i29i8pd2h1h97j8zk62bp8pfib-neomutt-20180323/bin
patching script interpreter paths in /nix/store/74g3j5i29i8pd2h1h97j8zk62bp8pfib-neomutt-20180323
/nix/store/74g3j5i29i8pd2h1h97j8zk62bp8pfib-neomutt-20180323/libexec/neomutt/smime_keys: interpreter directive changed from " /usr/bin/perl -w" to "/nix/store/ydw3jmdf56xv9hf4msnbx41b8aa0rsss-perl-5.24.3/bin/perl -w"
/nix/store/74g3j5i29i8pd2h1h97j8zk62bp8pfib-neomutt-20180323/share/doc/neomutt/keybase/decrypt.sh: interpreter directive changed from "/bin/sh" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/sh"
/nix/store/74g3j5i29i8pd2h1h97j8zk62bp8pfib-neomutt-20180323/share/doc/neomutt/keybase/install.sh: interpreter directive changed from "/bin/sh" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/sh"
/nix/store/74g3j5i29i8pd2h1h97j8zk62bp8pfib-neomutt-20180323/share/doc/neomutt/keybase/pgpdecrypt.sh: interpreter directive changed from "/bin/sh" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/sh"
/nix/store/74g3j5i29i8pd2h1h97j8zk62bp8pfib-neomutt-20180323/share/doc/neomutt/keybase/pgpverify.sh: interpreter directive changed from "/bin/sh" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/sh"
/nix/store/74g3j5i29i8pd2h1h97j8zk62bp8pfib-neomutt-20180323/share/doc/neomutt/keybase/verify.sh: interpreter directive changed from "/bin/sh" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/sh"
/nix/store/74g3j5i29i8pd2h1h97j8zk62bp8pfib-neomutt-20180323
```
