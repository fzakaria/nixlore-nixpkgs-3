From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Fixes for various bugs introduced by stdenv update in staging
Date: Thu, 20 Jul 2017 18:50:50 +0000
Message-ID: <27522.c316796264@nixpkgs.nixlore.dev>
In-Reply-To: <27522@nixpkgs.nixlore.dev>
References: <27522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27522#issuecomment-316796264
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I disagree with the CONTRIBUTOR part. First, I've never used nox myself, so I'm hesistant to make it a hard requirement for other contributors.

I have a fix in staging that has been blocked for days while I clean up someone else's mess. Sweeping changes were made to `stdenv` with--as far as I can tell--no testing. IIUC, `staging` is for building binaries in anticipation of merging into `master`; it's not a dumping ground for half-finished experiments. ATM, you can't build even a simple system off `staging`. You can't even build Nix itself on `staging`!

My radical suggestions will prevent this from happening in the future, but if you don't like them, come up with something better.
