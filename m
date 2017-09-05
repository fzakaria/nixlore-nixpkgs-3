From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[Discussion]_On_updating_Leksah_=E2=80=94_and_packages_that?= =?utf-8?q?_define_nontrivial_default.nix_in_their_repo?=
Date: Tue, 05 Sep 2017 13:43:50 +0000
Message-ID: <28931.c327179262@nixpkgs.nixlore.dev>
In-Reply-To: <28931@nixpkgs.nixlore.dev>
References: <28931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28931#issuecomment-327179262
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nixpkgs (= must be possible to evaluate without downloads) 

Why this? There is no need for that. `fetchTarball` exactly solves this issue, its just not in Nix stable. It fetches and unpacks an archive during evaluation, but it is not import from derivation.
