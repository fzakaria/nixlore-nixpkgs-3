From: "spiderbit" <spiderbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Try to package gaminganywhere
Date: Sun, 24 Feb 2019 11:53:55 +0000
Message-ID: <56273.c466766988@nixpkgs.nixlore.dev>
In-Reply-To: <56273@nixpkgs.nixlore.dev>
References: <56273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56273#issuecomment-466766988
X-GitHub-Login: spiderbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well I used the "or better" line so I do no fetchurl stuff.
```
nix-build -E 'with import <nixpkgs> {}; callPackage ./gaming.nix {}'
```
and yes I tried gnutar, or do you mean in the buildscript? I think only the package name is gnutar as command you use still tar right?
