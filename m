From: "mredaelli" <mredaelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rstudio qt error
Date: Sat, 27 Oct 2018 22:07:37 +0000
Message-ID: <48826.c433658920@nixpkgs.nixlore.dev>
In-Reply-To: <48826@nixpkgs.nixlore.dev>
References: <48826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48826#issuecomment-433658920
X-GitHub-Login: mredaelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm...
```
[nix-shell:/tmp]$  for i in $(echo $QT_PLUGIN_PATH | sed s"/[:]/\n/g"); do ls $i; done
ls: cannot access '/home/mredaelli/.nix-profile/lib/qt4/plugins': No such file or directory
ls: cannot access '/home/mredaelli/.nix-profile/lib/kde4/plugins': No such file or directory
ls: cannot access '/nix/var/nix/profiles/default/lib/qt4/plugins': No such file or directory
ls: cannot access '/nix/var/nix/profiles/default/lib/kde4/plugins': No such file or directory
ls: cannot access '/run/current-system/sw/lib/qt4/plugins': No such file or directory
ls: cannot access '/run/current-system/sw/lib/kde4/plugins': No such file or directory
ls: cannot access '/etc/profiles/per-user/mredaelli/lib/qt4/plugins': No such file or directory
ls: cannot access '/etc/profiles/per-user/mredaelli/lib/kde4/plugins': No such file or directory
```
