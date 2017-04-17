From: "johnramsden" <johnramsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: znapzend service: reload is broken
Date: Mon, 17 Apr 2017 22:43:51 +0000
Message-ID: <24438.c294617200@nixpkgs.nixlore.dev>
In-Reply-To: <24438@nixpkgs.nixlore.dev>
References: <24438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24438#issuecomment-294617200
X-GitHub-Login: johnramsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if this is related.

I have enabled znapzend but the service isn't being started.

```
systemctl status znapzend
● znapzend.service - ZnapZend - ZFS Backup System
   Loaded: loaded (/nix/store/3bmsi4s20b46n61i0n8mjzjm3jsin3b6-unit-znapzend.service/znapzend.service; link
   Active: inactive (dead)
```

Shouldn't it be started and enabled after setting `znapzend.enable = true;`?
