From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't start FreeCAD on Debian
Date: Tue, 19 Nov 2019 07:15:47 +0000
Message-ID: <73725.c555368024@nixpkgs.nixlore.dev>
In-Reply-To: <73725@nixpkgs.nixlore.dev>
References: <73725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73725#issuecomment-555368024
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>**To Reproduce**
>Steps to reproduce the behavior:
>1. Go on debian unstable (not tested on NixOs)
>2. install latest nix with `curl https://nixos.org/nix/install | sh`
>3. install FreeCAD with `nix-env -iA nixpkgs.freecad`
>4. launch FreeCAD with `FreeCAD`.

What is your (Debian) system fontconfig version and what is the fontconfig version Nixpkgs offer you?
