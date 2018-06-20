From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx-qt5: fix build with Qt 5.11
Date: Wed, 20 Jun 2018 10:22:49 +0000
Message-ID: <42297.c398700969@nixpkgs.nixlore.dev>
In-Reply-To: <42297@nixpkgs.nixlore.dev>
References: <42297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42297#issuecomment-398700969
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you apply a patch with `fetchpatch` instead? https://github.com/fcitx/fcitx-qt5/commit/af033e3d5305108eecc568adff7f8b2da5831ed6

Then we know when to drop the patch on updates.
