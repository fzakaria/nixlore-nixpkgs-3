From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glava: init at v1.4.5
Date: Wed, 04 Jul 2018 02:33:35 +0000
Message-ID: <42103.c402345509@nixpkgs.nixlore.dev>
In-Reply-To: <42103@nixpkgs.nixlore.dev>
References: <42103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42103#issuecomment-402345509
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`glava --copy-config` now works though the resulting directory has symlinks for its directories to `/nix/store/*glava-VERSION/etc/xdg/glava`
```
glava/bars
glava/circle
glava/graph
glava/radial
glava/util
glava/wave
```
