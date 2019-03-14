From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_wrapGAppsHook:_add_package=E2=80=99s_own_module?= =?utf-8?q?s_to_GIO=5FEXTRA=5FMODULES?=
Date: Thu, 14 Mar 2019 12:21:41 +0000
Message-ID: <57603.c472829996@nixpkgs.nixlore.dev>
In-Reply-To: <57603@nixpkgs.nixlore.dev>
References: <57603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57603#issuecomment-472829996
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, our setup hooks are not well written :grin: 

> However, a dependency specified twice will have its setup hook run twice, and that could easily change the build environment (though a well-written setup hook will therefore strive to be idempotent so this is in fact not observable).
>
> —https://nixos.org/nixpkgs/manual/#ssec-setup-hooks

Edit: split off an issue https://github.com/NixOS/nixpkgs/issues/57638
