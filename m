From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: evolution doesn't work
Date: Sat, 23 Feb 2019 17:16:32 +0000
Message-ID: <12756.c466670284@nixpkgs.nixlore.dev>
In-Reply-To: <12756@nixpkgs.nixlore.dev>
References: <12756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12756#issuecomment-466670284
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce (at least part of) this on `19.03pre169108.36f31600749 (Koi)`.

The settings are not modifiable and I get a lot of

```
(evolution:16370): dconf-WARNING **: failed to commit changes to dconf: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name ca.desrt.dconf was not provided by any .service files
```
