From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hasktags: remove bin/test
Date: Thu, 08 Sep 2016 17:26:46 +0000
Message-ID: <18403.c245673873@nixpkgs.nixlore.dev>
In-Reply-To: <18403@nixpkgs.nixlore.dev>
References: <18403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18403#issuecomment-245673873
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this probably should happen in `haskell.packages`, otherwise haskell packages that depend on this would still break.
