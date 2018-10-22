From: "xurei" <xurei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot open gnome-control-center
Date: Mon, 22 Oct 2018 17:37:47 +0000
Message-ID: <48819.c431909590@nixpkgs.nixlore.dev>
In-Reply-To: <48819@nixpkgs.nixlore.dev>
References: <48819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48819#issuecomment-431909590
X-GitHub-Login: xurei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From cache I think. I'm using NixOS configuration :
```
  services.gnome3.chrome-gnome-shell.enable = true;
  services.xserver.desktopManager.gnome3.enable = true;
```
