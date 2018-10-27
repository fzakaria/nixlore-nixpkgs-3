From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] znc: add configure options
Date: Sat, 27 Oct 2018 16:15:09 +0000
Message-ID: <48683.c433633860@nixpkgs.nixlore.dev>
In-Reply-To: <48683@nixpkgs.nixlore.dev>
References: <48683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48683#issuecomment-433633860
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48683&attempt_id=00bd2290-c167-44e1-8b08-525d916fe8a8)

Attempted: znc, zncModules

Partial log (click to expand)
```
builder for '/nix/store/pry7bf3ciqbpvq8yjxzczjqcvciwl754-znc-playback-git-2015-08-04.drv' failed with exit code 1
Building "fish.so" for ZNC 1.7.1... /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/ld: cannot find -lz
collect2: error: ld returned 1 exit status
[ !! ] Error while building "fish.so"
builder for '/nix/store/073flbm6578p2flhgpagy4186mavgkxk-znc-fish-git-2014-10-10.drv' failed with exit code 1
Building "push.so" for ZNC 1.7.1... /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/ld: cannot find -lz
collect2: error: ld returned 1 exit status
[ !! ] Error while building "push.so"
builder for '/nix/store/1vm3c5kwhv4pi68fs3lvsmb0sm9n8rsr-znc-push-git-2016-10-12.drv' failed with exit code 1
error: build of '/nix/store/073flbm6578p2flhgpagy4186mavgkxk-znc-fish-git-2014-10-10.drv', '/nix/store/1vm3c5kwhv4pi68fs3lvsmb0sm9n8rsr-znc-push-git-2016-10-12.drv', '/nix/store/919z4pcb8bd0vnwr2z55bfxqa238l3z9-znc-clientbuffer-git-2015-08-27.drv', '/nix/store/h9nlzg9kbyy8ixz0aflqbmhibg4mh0br-znc-backlog-git-2017-06-13.drv', '/nix/store/pry7bf3ciqbpvq8yjxzczjqcvciwl754-znc-playback-git-2015-08-04.drv', '/nix/store/rxilxwxcyvf0kfgc7g8d2jaxfgkqhvm1-znc-privmsg-git-2015-02-22.drv' failed
```
