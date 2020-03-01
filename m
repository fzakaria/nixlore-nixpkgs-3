From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] soulseekqt: fix icons, change unpack method, update homepage, more generic appimage handling
Date: Sun, 01 Mar 2020 15:40:59 +0000
Message-ID: <75392.c593111036@nixpkgs.nixlore.dev>
In-Reply-To: <75392@nixpkgs.nixlore.dev>
References: <75392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75392#issuecomment-593111036
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It fails to build 
```
convert: unable to open image `SoulseekQt.png': No such file or directory @ error/blob.c/OpenBlob/2881.
convert: no images defined `/nix/store/f583rkdjbsdx7dbb7p3vf2hglv2nz03v-soulseekqt-2018-1-30/share/icons/hicolor/16x16/apps/SoulseekQt.png' @ error/convert.c/ConvertImageCommand/3235.
```
