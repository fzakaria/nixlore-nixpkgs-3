From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poco: 1.7.8 -> 1.8.1
Date: Wed, 28 Feb 2018 12:43:55 +0000
Message-ID: <35970.c369228172@nixpkgs.nixlore.dev>
In-Reply-To: <35970@nixpkgs.nixlore.dev>
References: <35970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35970#issuecomment-369228172
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35970&attempt_id=7a3fa937-2c05-4400-aeb4-ef430e4f802a)

Partial log (click to expand)
```
shrinking /nix/store/s64y4qglzs6lkkrrrmwxxcz3774ccmfl-poco-1.8.1/lib/libPocoMongoDB.so.51
shrinking /nix/store/s64y4qglzs6lkkrrrmwxxcz3774ccmfl-poco-1.8.1/lib/libPocoNet.so.51
shrinking /nix/store/s64y4qglzs6lkkrrrmwxxcz3774ccmfl-poco-1.8.1/lib/libPocoUtil.so.51
shrinking /nix/store/s64y4qglzs6lkkrrrmwxxcz3774ccmfl-poco-1.8.1/lib/libPocoJSON.so.51
shrinking /nix/store/s64y4qglzs6lkkrrrmwxxcz3774ccmfl-poco-1.8.1/lib/libPocoXML.so.51
shrinking /nix/store/s64y4qglzs6lkkrrrmwxxcz3774ccmfl-poco-1.8.1/lib/libPocoFoundation.so.51
strip is /nix/store/viv0il4zpdqj4p7yamwbmn2k9pb8dcnv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/s64y4qglzs6lkkrrrmwxxcz3774ccmfl-poco-1.8.1/lib  /nix/store/s64y4qglzs6lkkrrrmwxxcz3774ccmfl-poco-1.8.1/bin
patching script interpreter paths in /nix/store/s64y4qglzs6lkkrrrmwxxcz3774ccmfl-poco-1.8.1
checking for references to /build in /nix/store/s64y4qglzs6lkkrrrmwxxcz3774ccmfl-poco-1.8.1...
```
