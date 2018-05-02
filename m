From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission-gtk: 2.93 -> 2.94
Date: Wed, 02 May 2018 16:20:20 +0000
Message-ID: <39862.c386035919@nixpkgs.nixlore.dev>
In-Reply-To: <39862@nixpkgs.nixlore.dev>
References: <39862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39862#issuecomment-386035919
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39862&attempt_id=83465de6-0499-4121-a1e5-529868e655ce)

Attempted: transmission-gtk

Partial log (click to expand)
```
shrinking /nix/store/rrv63vkx445812asl2cycwj4sd6qbwa2-transmission-gtk-2.94/bin/.transmission-daemon-wrapped
shrinking /nix/store/rrv63vkx445812asl2cycwj4sd6qbwa2-transmission-gtk-2.94/bin/.transmission-remote-wrapped
shrinking /nix/store/rrv63vkx445812asl2cycwj4sd6qbwa2-transmission-gtk-2.94/bin/.transmission-cli-wrapped
shrinking /nix/store/rrv63vkx445812asl2cycwj4sd6qbwa2-transmission-gtk-2.94/bin/.transmission-gtk-wrapped
gzipping man pages under /nix/store/rrv63vkx445812asl2cycwj4sd6qbwa2-transmission-gtk-2.94/share/man/
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rrv63vkx445812asl2cycwj4sd6qbwa2-transmission-gtk-2.94/bin
patching script interpreter paths in /nix/store/rrv63vkx445812asl2cycwj4sd6qbwa2-transmission-gtk-2.94
checking for references to /build in /nix/store/rrv63vkx445812asl2cycwj4sd6qbwa2-transmission-gtk-2.94...
/nix/store/rrv63vkx445812asl2cycwj4sd6qbwa2-transmission-gtk-2.94
```
