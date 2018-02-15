From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] irssi: 1.1.0 -> 1.1.1
Date: Thu, 15 Feb 2018 20:29:03 +0000
Message-ID: <35018.c366051696@nixpkgs.nixlore.dev>
In-Reply-To: <35018@nixpkgs.nixlore.dev>
References: <35018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35018#issuecomment-366051696
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35018&attempt_id=e93b6056-ad5d-49ec-9578-fb5d68a5c293)

Partial log (click to expand)
```
make[3]: Leaving directory '/private/tmp/nix-build-irssi-1.1.1.drv-0/irssi-1.1.1'
make[2]: Leaving directory '/private/tmp/nix-build-irssi-1.1.1.drv-0/irssi-1.1.1'
make[1]: Leaving directory '/private/tmp/nix-build-irssi-1.1.1.drv-0/irssi-1.1.1'
glibPreFixupPhase
post-installation fixup
gzipping man pages under /nix/store/zr92sfl2z9d9sl89jsjyvvbxh02p8bvc-irssi-1.1.1/share/man/
strip is /nix/store/5a88zk3jgimdmzg8rfhvm93kxib3njf9-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/zr92sfl2z9d9sl89jsjyvvbxh02p8bvc-irssi-1.1.1/lib  /nix/store/zr92sfl2z9d9sl89jsjyvvbxh02p8bvc-irssi-1.1.1/bin
patching script interpreter paths in /nix/store/zr92sfl2z9d9sl89jsjyvvbxh02p8bvc-irssi-1.1.1
/nix/store/zr92sfl2z9d9sl89jsjyvvbxh02p8bvc-irssi-1.1.1
```
