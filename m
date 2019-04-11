From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-generic-builder: backport to 19.03 add option to disable library-for-ghci
Date: Thu, 11 Apr 2019 03:30:01 +0000
Message-ID: <59146.c481951364@nixpkgs.nixlore.dev>
In-Reply-To: <59146@nixpkgs.nixlore.dev>
References: <59146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59146#issuecomment-481951364
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti @basvandijk @matthewbauer Would someone be able to do a quick review of this and merge it in?

We'd like to use this at work without having to vendor the Haskell generic-builder.nix script.  This change shouldn't cause any rebuilds.
