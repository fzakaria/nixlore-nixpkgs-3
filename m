From: "mrkkrp" <mrkkrp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A possible bug with setting flags for Haskell packages
Date: Sat, 11 Apr 2020 13:13:34 +0000
Message-ID: <84337.c612418578@nixpkgs.nixlore.dev>
In-Reply-To: <84337@nixpkgs.nixlore.dev>
References: <84337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84337#issuecomment-612418578
X-GitHub-Login: mrkkrp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was my mistake actually, because strangely the warnings about redundant modules are not reported with `ghc865` unlike `ghc883` which I used locally with Stack. Closing.
