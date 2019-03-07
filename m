From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE App Launcher not showing installed apps
Date: Thu, 07 Mar 2019 19:05:34 +0000
Message-ID: <56176.c470653400@nixpkgs.nixlore.dev>
In-Reply-To: <56176@nixpkgs.nixlore.dev>
References: <56176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56176#issuecomment-470653400
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I got that too. I think you can do this:

```
rm -f $HOME/.config/menus/applications-merged/xdg-desktop-menu-dummy.menu
```

and the run kbuildsyscoca5.
