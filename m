From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [RDY] fcitx: fix keyboard not found
Date: Wed, 27 Dec 2017 03:21:26 +0000
Message-ID: <29558.c354044796@nixpkgs.nixlore.dev>
In-Reply-To: <29558@nixpkgs.nixlore.dev>
References: <29558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29558#issuecomment-354044796
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the `fcitx-engines.libpinyin` build failure, there is a new [dependency on Qt 5 (fcitx-qt5)](https://github.com/fcitx/fcitx-libpinyin/commit/ab8319e284d22ea2f86c8c1e63128ecf30511a10).
As `fcitx-qt5` build is also failing, I would advice to fix it first.
