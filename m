From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[Discussion]_On_updating_Leksah_=E2=80=94_and_packages_that?= =?utf-8?q?_define_nontrivial_default.nix_in_their_repo?=
Date: Sun, 03 Sep 2017 14:45:46 +0000
Message-ID: <28931.c326809324@nixpkgs.nixlore.dev>
In-Reply-To: <28931@nixpkgs.nixlore.dev>
References: <28931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28931#issuecomment-326809324
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lheckemann, uh, rrright, it seems unpleasant. =(

@peti:
* many GI packages need https://github.com/leksah/leksah/blob/8ed4ea9ff78218c9fad5c3fd27d6632a125e5379/default.nix#L32
* I’m not sure about auto-generation of the `stdenv.isDarwin` parts…
* Leksah needs version 0.0 of `haskell-gi-overloading` https://github.com/leksah/leksah/blob/8ed4ea9ff78218c9fad5c3fd27d6632a125e5379/default.nix#L83
* @hamishmack, I probably forgot something, could you verify?
