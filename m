From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.qtbase: add cf-private on darwin
Date: Wed, 07 Nov 2018 00:34:12 +0000
Message-ID: <49845.c436460425@nixpkgs.nixlore.dev>
In-Reply-To: <49845@nixpkgs.nixlore.dev>
References: <49845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49845#issuecomment-436460425
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49845&attempt_id=e96f3c64-401f-4cb5-b4a8-5e12fe8fae1b)

Attempted: qt5.qtbase

Partial log (click to expand)
```
these paths will be fetched (8.60 MiB download, 33.21 MiB unpacked):
  /nix/store/6cm7plahdk3sgcynv506cj416g37bljc-libinput-1.12.2
  /nix/store/c4d9qgyyx6p2gydbbh5wpp4mxvwgc64n-qtbase-5.11.1-bin
  /nix/store/r6n4b9crppc0rmrr2z46xkqa87agydqy-qtbase-5.11.1
  /nix/store/wlfk41rdg69vl2rsh1ib7lpda837v27j-libwacom-0.29
copying path '/nix/store/wlfk41rdg69vl2rsh1ib7lpda837v27j-libwacom-0.29' from 'https://cache.nixos.org'...
copying path '/nix/store/6cm7plahdk3sgcynv506cj416g37bljc-libinput-1.12.2' from 'https://cache.nixos.org'...
copying path '/nix/store/r6n4b9crppc0rmrr2z46xkqa87agydqy-qtbase-5.11.1' from 'https://cache.nixos.org'...
copying path '/nix/store/c4d9qgyyx6p2gydbbh5wpp4mxvwgc64n-qtbase-5.11.1-bin' from 'https://cache.nixos.org'...
/nix/store/c4d9qgyyx6p2gydbbh5wpp4mxvwgc64n-qtbase-5.11.1-bin
```
