From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[Discussion]_On_updating_Leksah_=E2=80=94_and_packages_that?= =?utf-8?q?_define_nontrivial_default.nix_in_their_repo?=
Date: Tue, 05 Sep 2017 14:17:47 +0000
Message-ID: <28931.c327189545@nixpkgs.nixlore.dev>
In-Reply-To: <28931@nixpkgs.nixlore.dev>
References: <28931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28931#issuecomment-327189545
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are middle grounds as well. We can include just name and metadata info in nixpkgs and fetch the rest, or we can teach querying tools to distinguish between packages with metadata fully available vs not and let the user decide which behavior they want. See also https://github.com/NixOS/rfcs/pull/14
