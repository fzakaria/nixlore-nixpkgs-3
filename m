From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ratpoints: 2.1.3 -> 2.1.3.p4; add darwin support
Date: Wed, 15 Aug 2018 06:23:12 +0000
Message-ID: <45009.c413105320@nixpkgs.nixlore.dev>
In-Reply-To: <45009@nixpkgs.nixlore.dev>
References: <45009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45009#issuecomment-413105320
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45009&attempt_id=52790089-616d-4b6a-a6cd-b765a3505581)

Attempted: ratpoints

Partial log (click to expand)
```
cp libratpoints.a /nix/store/xx5kbxdh3gql8bxdagfrs2nbl4nk85xw-ratpoints-2.1.3.p4/lib/
chmod 644 /nix/store/xx5kbxdh3gql8bxdagfrs2nbl4nk85xw-ratpoints-2.1.3.p4/lib/libratpoints.a
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xx5kbxdh3gql8bxdagfrs2nbl4nk85xw-ratpoints-2.1.3.p4
shrinking /nix/store/xx5kbxdh3gql8bxdagfrs2nbl4nk85xw-ratpoints-2.1.3.p4/bin/ratpoints
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xx5kbxdh3gql8bxdagfrs2nbl4nk85xw-ratpoints-2.1.3.p4/lib  /nix/store/xx5kbxdh3gql8bxdagfrs2nbl4nk85xw-ratpoints-2.1.3.p4/bin
patching script interpreter paths in /nix/store/xx5kbxdh3gql8bxdagfrs2nbl4nk85xw-ratpoints-2.1.3.p4
checking for references to /build in /nix/store/xx5kbxdh3gql8bxdagfrs2nbl4nk85xw-ratpoints-2.1.3.p4...
/nix/store/xx5kbxdh3gql8bxdagfrs2nbl4nk85xw-ratpoints-2.1.3.p4
```
