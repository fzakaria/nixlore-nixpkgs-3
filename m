From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.mutter328: backport changes from 3.32
Date: Thu, 25 Apr 2019 15:30:21 +0000
Message-ID: <60210.c486722758@nixpkgs.nixlore.dev>
In-Reply-To: <60210@nixpkgs.nixlore.dev>
References: <60210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60210#issuecomment-486722758
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Packages that use of mutter328 shouldn't have access to mutter-3.32's schema, so this shouldn't be any problem for us really.

Tiny win for purity :grinning: 

> If the patches doesn't bring any extra functionality we shouldn't really need them TBH, but it doesn't hurt ofc. to pull them in.

> https://gitlab.gnome.org/GNOME/mutter/merge_requests/133
>  But g-s-d still did take care of the policy, figuring out which display-mappable input device belongs to which display.
>This series of commits move this role within mutter as well, making it possible to drop a good chunk of code in g-s-d.

So I guess it was dropped from [g-s-d 3.32](https://gitlab.gnome.org/GNOME/gnome-settings-daemon/merge_requests/37) so this function is now missing here?
