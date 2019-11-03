From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnu-efi: Use their crosscompilation support correctly
Date: Sun, 03 Nov 2019 10:35:33 +0000
Message-ID: <72694.c549123590@nixpkgs.nixlore.dev>
In-Reply-To: <72694@nixpkgs.nixlore.dev>
References: <72694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72694#issuecomment-549123590
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(FTR it is also possible to set `CROSS_COMPILE` only when we are actually cross-compiling, but that would just result in a bunch of `if`s and I don’t think is worth it.)
