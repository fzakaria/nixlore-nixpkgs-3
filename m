From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix some GHC dependencies on iOS
Date: Sat, 12 May 2018 06:24:53 +0000
Message-ID: <40393.c388533855@nixpkgs.nixlore.dev>
In-Reply-To: <40393@nixpkgs.nixlore.dev>
References: <40393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40393#issuecomment-388533855
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also left out 1bb628711d6a41e104b241ca9fcdf7918134b1ae. I think it's better to just require people to use `haskell.packages.integer-simple`; that way they don't have to do overrides to work with the `gmp` version (which I believe we expect to have working eventually?)
