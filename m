From: "madjar" <madjar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargoSnapshot: Add package
Date: Sat, 20 Sep 2014 08:52:32 +0000
Message-ID: <4074.c56261334@nixpkgs.nixlore.dev>
In-Reply-To: <4074@nixpkgs.nixlore.dev>
References: <4074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4074#issuecomment-56261334
X-GitHub-Login: madjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I asked the cargo team to make a new snapshot that include "cargo fetch".[1] Could you change your PR to use it? That would it easier for me to for the rest.

Also, do you want to merge this pull request as-is? Or wait till I'm finished with cargo2nix, so that cargo itself can be packaged?

[1] https://github.com/rust-lang/cargo/blob/master/src/snapshots.txt
