From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_wrapGAppsHook:_add_package=E2=80=99s_own_module?= =?utf-8?q?s_to_GIO=5FEXTRA=5FMODULES?=
Date: Thu, 14 Mar 2019 18:09:04 +0000
Message-ID: <57603.c472994659@nixpkgs.nixlore.dev>
In-Reply-To: <57603@nixpkgs.nixlore.dev>
References: <57603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57603#issuecomment-472994659
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would remove it but there are still many unwrapped apps (QT). Maybe we could add an `gnome3.enableImpureClusterfuck` option and disable it by default.
