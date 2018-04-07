From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hangups: 0.4.4
Date: Sat, 07 Apr 2018 21:48:28 +0000
Message-ID: <38255.c379501606@nixpkgs.nixlore.dev>
In-Reply-To: <38255@nixpkgs.nixlore.dev>
References: <38255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38255#issuecomment-379501606
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38255&attempt_id=f885ddf4-933a-43f1-a4fc-af59532f1b4c)

Attempted: python2.pkgs.readlike, python3.pkgs.readlike, python3.pkgs.ReParser, hangups

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/gyyxhn0gz00fwqhfsqv5cw1a798sp366-hangups-0.4.4/lib  /nix/store/gyyxhn0gz00fwqhfsqv5cw1a798sp366-hangups-0.4.4/bin
patching script interpreter paths in /nix/store/gyyxhn0gz00fwqhfsqv5cw1a798sp366-hangups-0.4.4
checking for references to /tmp/nix-build-hangups-0.4.4.drv-0 in /nix/store/gyyxhn0gz00fwqhfsqv5cw1a798sp366-hangups-0.4.4...
wrapping `/nix/store/gyyxhn0gz00fwqhfsqv5cw1a798sp366-hangups-0.4.4/bin/hangups'...
running install tests
running check
/nix/store/rxjymrsla65igw2zjpp31az8zksjbb8l-python2.7-readlike-0.1.2
/nix/store/nrxqrjjfszga3fgd2dfrmbwvinfp4avs-python3.6-readlike-0.1.2
/nix/store/b5p4y4r8751byzxn6d91ap1yd4wla2lh-python3.6-ReParser-1.4.3
/nix/store/gyyxhn0gz00fwqhfsqv5cw1a798sp366-hangups-0.4.4
```
