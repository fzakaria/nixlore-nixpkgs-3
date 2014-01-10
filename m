From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome3 improvements
Date: Fri, 10 Jan 2014 10:51:44 +0000
Message-ID: <247.c32018293@nixpkgs.nixlore.dev>
In-Reply-To: <247@nixpkgs.nixlore.dev>
References: <247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247#issuecomment-32018293
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have started to package gnome3 3.10 packages, see http://hydra.nixos.org/eval/1052217

There are two issues currently:
- glib schemas conflicts (see #1455). I have a prototype solution, still needs some tinkering
- theme/icons are missing: this is driving me nuts
