From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ponyc: 0.22.2 -> 0.22.3
Date: Sat, 02 Jun 2018 07:44:48 +0000
Message-ID: <41380.c394067090@nixpkgs.nixlore.dev>
In-Reply-To: <41380@nixpkgs.nixlore.dev>
References: <41380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41380#issuecomment-394067090
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41380&attempt_id=75b6cf88-e227-4e1c-b8f9-9427393a2a6c)

Attempted: ponyc

Partial log (click to expand)
```
Writing ./examples.o
Linking ./examples1
All examples compile!
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bqzsyfrx7wayak2g3ixl1gz2vp3hb4hl-ponyc-0.22.3
shrinking /nix/store/bqzsyfrx7wayak2g3ixl1gz2vp3hb4hl-ponyc-0.22.3/lib/pony/0.22.3/bin/ponyc
patching script interpreter paths in /nix/store/bqzsyfrx7wayak2g3ixl1gz2vp3hb4hl-ponyc-0.22.3
checking for references to /build in /nix/store/bqzsyfrx7wayak2g3ixl1gz2vp3hb4hl-ponyc-0.22.3...
/nix/store/bqzsyfrx7wayak2g3ixl1gz2vp3hb4hl-ponyc-0.22.3
```
