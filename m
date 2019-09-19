From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nm-tray: init at 0.4.3
Date: Thu, 19 Sep 2019 09:28:17 +0000
Message-ID: <69059.c533048167@nixpkgs.nixlore.dev>
In-Reply-To: <69059@nixpkgs.nixlore.dev>
References: <69059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69059#issuecomment-533048167
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested in nix-review, it worked but had no icon ? I am using i3
```
QSystemTrayIcon::setVisible: No Icon set
nm-tray: starting connection editor  ("xterm", "-e", "nmtui-edit")
nm-tray: connection editor  ("xterm", "-e", "nmtui-edit")  finished, exitCode= 0 , exitStatus= QProcess::NormalExit
```
