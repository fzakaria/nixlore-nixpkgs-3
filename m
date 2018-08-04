From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/64] Staging next
Date: Sat, 04 Aug 2018 09:56:17 +0000
Message-ID: <44447.c410438025@nixpkgs.nixlore.dev>
In-Reply-To: <44447@nixpkgs.nixlore.dev>
References: <44447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44447#issuecomment-410438025
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44447&attempt_id=27890ef4-1440-44f6-a5eb-8f2c6db15995)

Attempted: darwin.objc4, glib, libuv

The following builds were skipped because they don't evaluate on x86_64-darwin: hydra, mesa_drivers, paprefs, pulseaudio, wxGTK30

Partial log (click to expand)
```
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


these paths will be fetched (1.87 MiB download, 10.88 MiB unpacked):
  /nix/store/i02v4z9m5nfwvq1kqvk5qlbhmyhrfwy2-glib-2.56.0
copying path '/nix/store/i02v4z9m5nfwvq1kqvk5qlbhmyhrfwy2-glib-2.56.0' from 'https://cache.nixos.org'...
/nix/store/zbzli5qxrsycnmq62ncw40l0m8bxjjwq-objc4-osx-10.11.6
/nix/store/i02v4z9m5nfwvq1kqvk5qlbhmyhrfwy2-glib-2.56.0
/nix/store/knvgv3823pn0k4rlwa52zz9i023l4831-libuv-1.21.0
```
