From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] Add package: luakit
Date: Wed, 21 Jan 2015 10:32:14 +0000
Message-ID: <5805.c70815660@nixpkgs.nixlore.dev>
In-Reply-To: <5805@nixpkgs.nixlore.dev>
References: <5805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5805#issuecomment-70815660
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't build for me locally, make sure you have enabled chroot builds:

```
building common/tokenize.h
./build-utils/gentokens.lua common/tokenize.list common/tokenize.h
make: ./build-utils/gentokens.lua: Command not found
make: *** [common/tokenize.h] Error 127
builder for ‘/nix/store/b5v6zxn0px03w8via3vnb3d5hisp3kxv-luakit-2012.09.13.drv’ failed with exit code 2
error: build of ‘/nix/store/b5v6zxn0px03w8via3vnb3d5hisp3kxv-luakit-2012.09.13.drv’ failed
```
