From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_wrapGAppsHook:_add_package=E2=80=99s_own_module?= =?utf-8?q?s_to_GIO=5FEXTRA=5FMODULES?=
Date: Thu, 14 Mar 2019 18:20:32 +0000
Message-ID: <57603.c472999062@nixpkgs.nixlore.dev>
In-Reply-To: <57603@nixpkgs.nixlore.dev>
References: <57603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57603#issuecomment-472999062
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would remove it but there are still many unwrapped apps (QT).

Aren't wrappers for QT apps incoming? So maybe removing it completely isn't  far off.
##### should open an issue to streamline us dropping it?

>  Maybe we could add an `gnome3.enableImpureClusterfuck` option and disable it by default.

Well that does get the point across just fine :+1: 
But maybe it's not in our best interest to start hiding things, so when the time is right.
