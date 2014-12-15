From: "alicerum" <alicerum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: terminus_font is not in fontcache
Date: Mon, 15 Dec 2014 08:28:53 +0000
Message-ID: <5340.c66962272@nixpkgs.nixlore.dev>
In-Reply-To: <5340@nixpkgs.nixlore.dev>
References: <5340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5340#issuecomment-66962272
X-GitHub-Login: alicerum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of `/etc/fonts/fonts.conf` is
```
<dir>/nix/store/i04pn1y3xccg9gxp3sbpcsymfj9zh93g-terminus-font-4.39</dir>
```
But `fc-list | grep i04pn1y` gives no result even after `fc-cache -rv`
