From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[Discussion]_On_updating_Leksah_=E2=80=94_and_packages_that?= =?utf-8?q?_define_nontrivial_default.nix_in_their_repo?=
Date: Mon, 04 Sep 2017 06:48:58 +0000
Message-ID: <28931.c326879412@nixpkgs.nixlore.dev>
In-Reply-To: <28931@nixpkgs.nixlore.dev>
References: <28931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28931#issuecomment-326879412
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shlevy wouldn't recursive nix have the same problem as IFD in this case, i.e. needing to download more stuff before a package's meta attribute can be evaluated? I don't see how that problem is solved in this case.
