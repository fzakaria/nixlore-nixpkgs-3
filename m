From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] [WIP] deepin: updates, new packages and fixes
Date: Wed, 19 Dec 2018 02:59:50 +0000
Message-ID: <52403.c448452256@nixpkgs.nixlore.dev>
In-Reply-To: <52403@nixpkgs.nixlore.dev>
References: <52403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52403#issuecomment-448452256
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Btw, buildGoPackage and stdenv.mkDerviation both default name from pname and version.
>
>Might be something you want to drop later.

@worldofpeace Should just removing (or commenting) the `name` attribute work? I have done that and I am getting the message:

```
error: undefined variable 'name' at /alt/nixpkgs/pkgs/desktops/deepin/deepin-screenshot/default.nix:41:48
```
