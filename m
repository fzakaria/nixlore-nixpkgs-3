From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Haskell builder: Use $abi/$libname as --libsubdir
Date: Mon, 25 Jun 2018 11:18:31 +0000
Message-ID: <42224.c399917608@nixpkgs.nixlore.dev>
In-Reply-To: <42224@nixpkgs.nixlore.dev>
References: <42224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42224#issuecomment-399917608
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ezyang Can you expand on the thrashing a bit? Is this likely to be a source of impurities between otherwise  identical nix builds on different machines or something?
