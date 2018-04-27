From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx-libpinyin: fix data path
Date: Fri, 27 Apr 2018 09:42:38 +0000
Message-ID: <39472.c384921020@nixpkgs.nixlore.dev>
In-Reply-To: <39472@nixpkgs.nixlore.dev>
References: <39472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39472#issuecomment-384921020
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39472&attempt_id=9f510227-46b8-4ffd-950b-be1af4d582ba)

The following builds were skipped because they don't evaluate on aarch64-linux: fcitx-libpinyin

Partial log (click to expand)
```
Cannot nix-instantiate `fcitx-libpinyin' because:
[31;1merror:[0m attribute 'fcitx-libpinyin' in selection path 'fcitx-libpinyin' not found

```
