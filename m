From: "hasufell" <hasufell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perl warning: setting locale failed
Date: Tue, 18 Aug 2020 08:24:01 +0000
Message-ID: <8398.c675336472@nixpkgs.nixlore.dev>
In-Reply-To: <8398@nixpkgs.nixlore.dev>
References: <8398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8398#issuecomment-675336472
X-GitHub-Login: hasufell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> export LOCALE_ARCHIVE="$(readlink ~/.nix-profile/lib/locale)/locale-archive"

This file does not exist on my installation.

```
$ ls ~/.nix-profile/lib/                                                                  Tue 10:22
  libnixexpr.so      libnixmain.so     libnixutil.so    pkgconfig
  libnixformat.so    libnixstore.so    perl5            systemd
```
