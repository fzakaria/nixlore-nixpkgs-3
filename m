From: "mhwombat" <mhwombat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_nix-build_fails_when_"src"_contains_Unicode_characters,_i.e?= =?utf-8?q?._"src_=3D_/tmp/cr=C3=A9at=C3=BAr"?=
Date: Wed, 03 Jun 2015 10:02:58 +0000
Message-ID: <8123.c108284460@nixpkgs.nixlore.dev>
In-Reply-To: <8123@nixpkgs.nixlore.dev>
References: <8123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8123#issuecomment-108284460
X-GitHub-Login: mhwombat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the problem may be that the directory name itself contains accented characters ("créatúr"). Renaming the directory seems to have got me past that point.
