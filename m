From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-pomodoro: Fix build for 3.16
Date: Tue, 09 Jun 2015 12:06:04 +0000
Message-ID: <8243.c110332436@nixpkgs.nixlore.dev>
In-Reply-To: <8243@nixpkgs.nixlore.dev>
References: <8243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8243#issuecomment-110332436
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

try to put that in your `configuration.nix`

```
services.xserver.desktopManager.gnome3.sessionPath = with pkgs.gnome3_16; [ pomodoro ];
```
