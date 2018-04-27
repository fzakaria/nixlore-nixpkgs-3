From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx-libpinyin: fix data path
Date: Fri, 27 Apr 2018 09:42:39 +0000
Message-ID: <39472.c384921023@nixpkgs.nixlore.dev>
In-Reply-To: <39472@nixpkgs.nixlore.dev>
References: <39472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39472#issuecomment-384921023
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39472&attempt_id=e3a11f25-61c0-485c-a23b-aedd1b07b47d)

The following builds were skipped because they don't evaluate on x86_64-linux: fcitx-libpinyin

Partial log (click to expand)
```
Cannot nix-instantiate `fcitx-libpinyin' because:
error: attribute 'fcitx-libpinyin' in selection path 'fcitx-libpinyin' not found

```
