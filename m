From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] XP-PEN G430 Driver: init at 20190820
Date: Sun, 15 Mar 2020 14:05:54 +0000
Message-ID: <76180.c599214817@nixpkgs.nixlore.dev>
In-Reply-To: <76180@nixpkgs.nixlore.dev>
References: <76180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76180#issuecomment-599214817
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When trying to build locally with the change from `qt5.qtbase` > `qtbase` i get the following error:
`error: anonymous function at /home/ivar/misc/nixpkgs/pkgs/misc/drivers/xp-pen-g430/default.nix:1:1 called without required argument 'qtbase', at /nix/store/lxid8qkmifw0bhyxa14qanvmkv5lkd5d-nixpkgs-20.09pre217039.13e7a3e1127/nixpkgs/lib/customisation.nix:69:16`
Not sure how to fix
