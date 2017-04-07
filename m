From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Gnome 3.22
Date: Fri, 07 Apr 2017 07:03:05 +0000
Message-ID: <17982.c292458290@nixpkgs.nixlore.dev>
In-Reply-To: <17982@nixpkgs.nixlore.dev>
References: <17982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17982#issuecomment-292458290
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thomastjeffery how did you verify this? Did you look in "Settings → Detail" ? The version number isn't the right one . I guess we're missing some env var during compiling or something like that.

Open a terminal and check it like this:
```
$ readlink $(type -P gnome-shell)
/nix/store/d8ai7shdgigd3rcfaxldrfrzvw2q0pzf-gnome-shell-3.22.0/bin/gnome-shell
```
