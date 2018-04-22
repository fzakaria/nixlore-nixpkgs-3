From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tox: libtoxcore and assorted tox client updates
Date: Sun, 22 Apr 2018 14:46:21 +0000
Message-ID: <39147.c383386647@nixpkgs.nixlore.dev>
In-Reply-To: <39147@nixpkgs.nixlore.dev>
References: <39147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39147#issuecomment-383386647
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39147&attempt_id=95990ef0-5515-463e-bd96-3c74df6748f3)

Attempted: toxvpn, toxic, qtox, ratox, libtoxcore

The following builds were skipped because they don't evaluate on aarch64-linux: utox

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/nf4hgjf1qd14xd9yrl3klpvfckl2s1lk-qtox-1.15.0/bin
patching script interpreter paths in /nix/store/nf4hgjf1qd14xd9yrl3klpvfckl2s1lk-qtox-1.15.0
checking for references to /build in /nix/store/nf4hgjf1qd14xd9yrl3klpvfckl2s1lk-qtox-1.15.0...
postPatchMkspecs
postPatchMkspecs
/nix/store/ss0va26k49g3mzfxvxyz3jjpy7zylj5w-toxvpn-2018-04-17
/nix/store/xsl1v7xsls47mc07lsbn6jv2card9rvw-toxic-0.8.2
/nix/store/nf4hgjf1qd14xd9yrl3klpvfckl2s1lk-qtox-1.15.0
/nix/store/xp1ridl7my6sv28pgb1gshdwm493gipy-ratox-0.4.20180303
/nix/store/n1qn9i9qy8qd10fvq06505l2885cdzvn-libtoxcore-0.2.2
```
