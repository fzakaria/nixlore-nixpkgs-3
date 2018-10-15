From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gsignond: init at 1.0.7
Date: Mon, 15 Oct 2018 03:23:03 +0000
Message-ID: <43133.c429697049@nixpkgs.nixlore.dev>
In-Reply-To: <43133@nixpkgs.nixlore.dev>
References: <43133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43133#issuecomment-429697049
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43133&attempt_id=cea1e00b-0e4a-4bbe-a6c2-b58f332d2868)

Attempted: gsignond, libgsignon-glib, gsignondPlugins.sasl, gsignondPlugins.oauth, gsignondPlugins.lastfm, gsignondPlugins.mail, signond, libsignon-glib

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/nvdcka4kf5pgc1b8dkk18z0qasgxabw9-gsignond-plugin-oauth-2018-10-04
checking for references to /build in /nix/store/nvdcka4kf5pgc1b8dkk18z0qasgxabw9-gsignond-plugin-oauth-2018-10-04...
/nix/store/gh9vc8d0pipbin69k1jsw31yq9plx38a-gsignond-2018-10-04
/nix/store/djxr77j275g65k5hcasx26bks3mcpn7a-libgsignon-glib-2018-09-10
/nix/store/83k0bwn0pkmq1wgqik1xad80ypnv400g-gsignond-plugin-sasl-2017-11-11
/nix/store/nvdcka4kf5pgc1b8dkk18z0qasgxabw9-gsignond-plugin-oauth-2018-10-04
/nix/store/gr5xa8fg8ks17j08rxmvvrd9zmici2iy-gsignond-plugin-lastfm-2018-05-07
/nix/store/ysg6c0xs6l164ryv9va9ia75d3a868mk-gsignond-plugin-mail-2018-10-04
/nix/store/yfp1a14injj7s7a1acbpxq7z5s08j3p1-signond-8.60
/nix/store/ajp92i6pbwf6iicakwynf3lfvbd5v1p9-libsignon-glib-2.0
```
