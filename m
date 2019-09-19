From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.34
Date: Thu, 19 Sep 2019 00:45:21 +0000
Message-ID: <68608.c532919216@nixpkgs.nixlore.dev>
In-Reply-To: <68608@nixpkgs.nixlore.dev>
References: <68608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68608#issuecomment-532919216
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased on https://hydra.nixos.org/eval/1542887#tabs-inputs eval.
I also noticed that we were using a gdk-pixbuf snapshot release and not a stable release.
Fixed in https://github.com/NixOS/nixpkgs/pull/68608/commits/b75b26d5b38eabbcd3ccb695dda48b43928f4091
