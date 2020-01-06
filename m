From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spectral: broken in nixos-unstable, can't build - can't find `olm`
Date: Mon, 06 Jan 2020 12:11:40 +0000
Message-ID: <77034.c571116507@nixpkgs.nixlore.dev>
In-Reply-To: <77034@nixpkgs.nixlore.dev>
References: <77034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77034#issuecomment-571116507
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ NIX_PATH=nixpkgs=/home/cole/code/nixpkgs nix-shell -p olm pkg-config
echo $PKG_CONFIG_PATH

```

Seems like the olm package doesn't (properly?) emit pkg-config pc files.
