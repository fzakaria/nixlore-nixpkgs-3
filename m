From: "pikajude" <pikajude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix binutils build on osx
Date: Thu, 24 Jul 2014 20:16:29 +0000
Message-ID: <3362.c50071949@nixpkgs.nixlore.dev>
In-Reply-To: <3362@nixpkgs.nixlore.dev>
References: <3362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3362#issuecomment-50071949
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-store -q --referrers /nix/store/bzvdg7g74rkw7p3zw3mqpp7ynnq4mxf1-binutils-2.23.1
/nix/store/bzvdg7g74rkw7p3zw3mqpp7ynnq4mxf1-binutils-2.23.1
/nix/store/gnk8w6qh6fwfamwy8ipl8zg149inw9rg-gcc-wrapper-4.8.3
/nix/store/fj2nw4s951amsl1fvak1wfd8xl1p1phl-libtool-2.4.2
/nix/store/hb92nfw5iapmrgy7c12h04vhp6yqb85b-ghc-7.8.3
```
