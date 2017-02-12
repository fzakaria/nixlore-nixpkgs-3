From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: JRE font letter missing problem on linux (not nixos)
Date: Sun, 12 Feb 2017 22:49:19 +0000
Message-ID: <22719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22719
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#22426 has some screenshots and details.

> Confirmed, but it seems this is not a problem with Squirrel directly, but instead an issue with Nix's JRE under Ubuntu. You can see the same issue of missing characters with:
>
> 
> (check out Nixpkgs master)
> $ nix-build . -A jre -o jre
> $ jre-jre/bin/policytool
> The contents of the File menu, and the Remove Policy Entry button, are missing a bunch of letters (in what appears to be the default Ubuntu sans-serif font).
> 
> (Ubuntu 16.04.1 x86_64, Nix 1.11.6, Nixpkgs 2dba30a.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22719
