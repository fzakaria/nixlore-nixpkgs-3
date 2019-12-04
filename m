From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrap-qt-apps-hook.sh: wrap binaries in ./sbin/
Date: Wed, 04 Dec 2019 21:07:00 +0000
Message-ID: <74990.c561838891@nixpkgs.nixlore.dev>
In-Reply-To: <74990@nixpkgs.nixlore.dev>
References: <74990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74990#issuecomment-561838891
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have the same issue with `wrapGAppsHook` because of ordering. I've just taken to having people not install things in sbin. 

I think there won't be a problem with things becoming double wrapped hopefully (because checking for elf interpreter).
