From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ponyc: 0.21.3 -> 0.22.2
Date: Wed, 30 May 2018 09:19:51 +0000
Message-ID: <41234.c393091456@nixpkgs.nixlore.dev>
In-Reply-To: <41234@nixpkgs.nixlore.dev>
References: <41234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41234#issuecomment-393091456
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41234&attempt_id=3a973ab1-4e2f-436a-9b9e-7c785338584e)

Attempted: ponyc

Partial log (click to expand)
```
Writing ./examples.o
Linking ./examples1
All examples compile!
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/l4maxid15j1p4dxj8nhgqa8mrh84fcy8-ponyc-0.22.2
shrinking /nix/store/l4maxid15j1p4dxj8nhgqa8mrh84fcy8-ponyc-0.22.2/lib/pony/0.22.2/bin/ponyc
patching script interpreter paths in /nix/store/l4maxid15j1p4dxj8nhgqa8mrh84fcy8-ponyc-0.22.2
checking for references to /build in /nix/store/l4maxid15j1p4dxj8nhgqa8mrh84fcy8-ponyc-0.22.2...
/nix/store/l4maxid15j1p4dxj8nhgqa8mrh84fcy8-ponyc-0.22.2
```
