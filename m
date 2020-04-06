From: "caadar" <caadar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: APL keyboard layout not accessible
Date: Mon, 06 Apr 2020 17:24:31 +0000
Message-ID: <82763.c609928824@nixpkgs.nixlore.dev>
In-Reply-To: <82763@nixpkgs.nixlore.dev>
References: <82763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82763#issuecomment-609928824
X-GitHub-Login: caadar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't load ```apl``` layout too:

```
$ setxkbmap apl
Error loading new keyboard description
```
My setup:
```
- system: `"x86_64-linux"`
 - host os: `Linux 5.4.30, NixOS, 20.03.git.0bb35152be8 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(user): `""`
 - channels(root): `""`
 - nixpkgs: `/src/nixos/nixpkgs`
```
(Found this bug report when try to build custom layout with ```services.xserver.extraLayouts```, without success though...)
