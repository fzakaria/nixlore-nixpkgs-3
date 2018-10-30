From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glibc: don't use bootstrap libgcc_s
Date: Tue, 30 Oct 2018 20:23:37 +0000
Message-ID: <36948.c434455735@nixpkgs.nixlore.dev>
In-Reply-To: <36948@nixpkgs.nixlore.dev>
References: <36948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36948#issuecomment-434455735
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36948&attempt_id=09cff752-ced1-4e43-9698-8842019bc381)

Attempted: glibc

Partial log (click to expand)
```
checking for references to /build in /nix/store/i079323dlrnj4ad70v1jkfa69cgs1lcm-glibc-2.27-bin...
cannot find section .dynamic
cannot find section .dynamic
moving /nix/store/i079323dlrnj4ad70v1jkfa69cgs1lcm-glibc-2.27-bin/sbin/* to /nix/store/i079323dlrnj4ad70v1jkfa69cgs1lcm-glibc-2.27-bin/bin
checking for references to /build in /nix/store/7pyy9g40ykq6mialcx5h289llcbm7xgy-glibc-2.27-dev...
could not find build ID of /nix/store/rykl223r9qhz8y554dfigkb0hzaa9n1i-glibc-2.27-static/lib/libmcheck.a, skipping
checking for references to /build in /nix/store/rykl223r9qhz8y554dfigkb0hzaa9n1i-glibc-2.27-static...
wrong ELF type
checking for references to /build in /nix/store/7dj59vn3xmkizlf5vhic526vzcz32ahi-glibc-2.27-debug...
/nix/store/m6zi8vfv96ngf2wl0605wd0snlrrnzxn-glibc-2.27
```
