From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] znc: add option to enable unicode support
Date: Thu, 18 Oct 2018 20:04:18 +0000
Message-ID: <48678.c431143643@nixpkgs.nixlore.dev>
In-Reply-To: <48678@nixpkgs.nixlore.dev>
References: <48678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48678#issuecomment-431143643
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48678&attempt_id=3915b9a7-7901-415e-a561-6fc3974ebaba)

Attempted: znc

Partial log (click to expand)
```

 If you need help with using ZNC, please visit our wiki at:
   https://znc.in
post-installation fixup
gzipping man pages under /nix/store/rf280kwnxgj11bj1jm6mvdcqzn7cr85f-znc-1.7.1/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/rf280kwnxgj11bj1jm6mvdcqzn7cr85f-znc-1.7.1/lib  /nix/store/rf280kwnxgj11bj1jm6mvdcqzn7cr85f-znc-1.7.1/bin
patching script interpreter paths in /nix/store/rf280kwnxgj11bj1jm6mvdcqzn7cr85f-znc-1.7.1
/nix/store/rf280kwnxgj11bj1jm6mvdcqzn7cr85f-znc-1.7.1/bin/znc-buildmod: interpreter directive changed from "/bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
/nix/store/rf280kwnxgj11bj1jm6mvdcqzn7cr85f-znc-1.7.1
```
