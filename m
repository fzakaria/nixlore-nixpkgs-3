From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] baresip: 0.5.10 -> 0.5.11
Date: Tue, 16 Oct 2018 07:56:58 +0000
Message-ID: <48542.c430138867@nixpkgs.nixlore.dev>
In-Reply-To: <48542@nixpkgs.nixlore.dev>
References: <48542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48542#issuecomment-430138867
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48542&attempt_id=5ed1d34f-beb5-4786-bc50-5fd00a30d65d)

Attempted: baresip

Partial log (click to expand)
```
shrinking /nix/store/dnffhndgr8xdqz1rzrsx4lp0d1iy8vs2-baresip-0.5.11/lib/baresip/modules/cairo.so
shrinking /nix/store/dnffhndgr8xdqz1rzrsx4lp0d1iy8vs2-baresip-0.5.11/lib/baresip/modules/g711.so
shrinking /nix/store/dnffhndgr8xdqz1rzrsx4lp0d1iy8vs2-baresip-0.5.11/lib/baresip/modules/natbd.so
shrinking /nix/store/dnffhndgr8xdqz1rzrsx4lp0d1iy8vs2-baresip-0.5.11/lib/baresip/modules/uuid.so
shrinking /nix/store/dnffhndgr8xdqz1rzrsx4lp0d1iy8vs2-baresip-0.5.11/bin/baresip
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dnffhndgr8xdqz1rzrsx4lp0d1iy8vs2-baresip-0.5.11/lib  /nix/store/dnffhndgr8xdqz1rzrsx4lp0d1iy8vs2-baresip-0.5.11/bin
patching script interpreter paths in /nix/store/dnffhndgr8xdqz1rzrsx4lp0d1iy8vs2-baresip-0.5.11
checking for references to /build in /nix/store/dnffhndgr8xdqz1rzrsx4lp0d1iy8vs2-baresip-0.5.11...
/nix/store/dnffhndgr8xdqz1rzrsx4lp0d1iy8vs2-baresip-0.5.11
```
