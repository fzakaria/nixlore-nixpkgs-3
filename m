From: "ierton" <ierton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Xfce
Date: Tue, 02 Apr 2013 11:52:20 +0000
Message-ID: <328.c15770723@nixpkgs.nixlore.dev>
In-Reply-To: <328@nixpkgs.nixlore.dev>
References: <328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328#issuecomment-15770723
X-GitHub-Login: ierton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ho-Ho-Ho! One final step was to add udisk2 to the list of systemd services and fix it a little. Here are modified versions of nixpkgs and nixos.

https://github.com/ierton/nixpkgs/tree/udisks2-xfce
https://github.com/ierton/nixos/tree/udisks2

On this stage thunar can view, mount and unmount flash drives and SD cards. 

Looks like thunar-volman knows nothing about gvfs because I still can
see 'unsupported USB' messages if it is enabled. When I disable thunar-volman
using thunar settings menu, messages dissapeared, but mounting still works as
before.

Also, I had to reboot my system, simple nixos-rebuild switch was not enough.
