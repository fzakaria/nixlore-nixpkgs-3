From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create NixTeX
Date: Mon, 14 Sep 2015 19:11:48 +0000
Message-ID: <287.c140179840@nixpkgs.nixlore.dev>
In-Reply-To: <287@nixpkgs.nixlore.dev>
References: <287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287#issuecomment-140179840
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Does not seem to run:

```
result/bin/luatex --version
dyld: Library not loaded: /nix/store/c6rpyb2cn29s1y0aaw0qb1ghaj11zpi9-texlive-core-big.bin-2015/lib/libtexlua52.5.dylib
  Referenced from: /nix/store/li9w6azjbcadg85xh7x8agkp4a182giw-texlive-core-big.bin-2015-luatex/bin/luatex
  Reason: image not found
[1]    80059 trace trap  result/bin/luatex --version
```
