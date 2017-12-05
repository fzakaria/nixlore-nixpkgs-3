From: "PierreR" <PierreR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] callCabal2nix: Don't rebuild unchanged cabal file (Fixed #23880)
Date: Tue, 05 Dec 2017 14:29:53 +0000
Message-ID: <30751.c349320422@nixpkgs.nixlore.dev>
In-Reply-To: <30751@nixpkgs.nixlore.dev>
References: <30751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30751#issuecomment-349320422
X-GitHub-Login: PierreR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ElvishJerricco I am using `nix-shell -A project release.nix` with [release.nix](http://nixpaste.lbr.uno/ONtawvJk)

I was using a simple version of this before with an older pinned nixpkgs version and it did refresh. If you don't see anything that is obviously wrong in 'release.nix' I will check that with older version to be sure.

Thanks for your quick feedback.
