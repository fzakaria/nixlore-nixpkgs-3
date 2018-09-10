From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dtkwm: init at 2.0.9
Date: Mon, 10 Sep 2018 04:01:47 +0000
Message-ID: <46461.c419781027@nixpkgs.nixlore.dev>
In-Reply-To: <46461@nixpkgs.nixlore.dev>
References: <46461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46461#issuecomment-419781027
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46461&attempt_id=9c0005de-2bba-4f79-b2e7-e4cb49d2b905)

Attempted: deepin.dtkwm

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pqa2vdn6v8r3645icffing2cqk7yly5v-dtkwm-2.0.9
shrinking /nix/store/pqa2vdn6v8r3645icffing2cqk7yly5v-dtkwm-2.0.9/lib/libdtkwm.so.2.0.6
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pqa2vdn6v8r3645icffing2cqk7yly5v-dtkwm-2.0.9/lib
patching script interpreter paths in /nix/store/pqa2vdn6v8r3645icffing2cqk7yly5v-dtkwm-2.0.9
checking for references to /build in /nix/store/pqa2vdn6v8r3645icffing2cqk7yly5v-dtkwm-2.0.9...
postPatchMkspecs
postPatchMkspecs
/nix/store/pqa2vdn6v8r3645icffing2cqk7yly5v-dtkwm-2.0.9
```
