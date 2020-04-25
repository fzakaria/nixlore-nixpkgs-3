From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] [WIP] plasma5: 5.17.5 -> 5.18.5
Date: Sat, 25 Apr 2020 01:26:24 +0000
Message-ID: <84542.c619298484@nixpkgs.nixlore.dev>
In-Reply-To: <84542@nixpkgs.nixlore.dev>
References: <84542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84542#issuecomment-619298484
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried fixing dde-kwin and I tried:
* patching in https://git.archlinux.org/svntogit/community.git/tree/trunk/kwin-5.17.patch?h=packages/deepin-kwin 
* https://github.com/linuxdeepin/dde-kwin/pull/106.patch

and getting those to apply, but the build still fails at obscure spots.

@romildo It should be fine to mark as broken because we don't have the deepin desktop module, so no one is going to really miss anything.
