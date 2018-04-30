From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell: build Setup.hs with a separate pkgdb
Date: Mon, 30 Apr 2018 22:08:20 +0000
Message-ID: <39735.c385543542@nixpkgs.nixlore.dev>
In-Reply-To: <39735@nixpkgs.nixlore.dev>
References: <39735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39735#issuecomment-385543542
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, now, everything works. I can compile not only `pandoc` and `qtah-generator` (both from nixpkgs and from git via `stack2nix`), but my projects that failed to build before these commits.
