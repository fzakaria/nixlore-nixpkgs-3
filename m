From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu: init at 482
Date: Wed, 22 Apr 2020 22:47:04 +0000
Message-ID: <84117.c618078905@nixpkgs.nixlore.dev>
In-Reply-To: <84117@nixpkgs.nixlore.dev>
References: <84117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84117#issuecomment-618078905
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This seems to be working well: https://github.com/JoshuaFern/nur-package-lab/blob/master/pkgs/misc/emulators/yuzu-mainline/default.nix

Thanks a lot! I couldn't figure this one out myself.

> Do you have sound by the way? I'm playing Pokemon Mystery Dungeon DX and I'm soundless over here. Not sure if it's a problem with this game, or if the sound isn't working in general.

Whoops, did not notice that one as i muted it beforehand since it'd sound all crackely because of the framerate. I'll add `alsaLib`, thanks again
