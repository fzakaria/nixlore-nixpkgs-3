From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add dontUse$framework$phase to buildRustPackage and friends
Date: Wed, 07 Aug 2019 15:57:55 +0000
Message-ID: <66148.c519160220@nixpkgs.nixlore.dev>
In-Reply-To: <66148@nixpkgs.nixlore.dev>
References: <66148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66148#issuecomment-519160220
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So you mean, we would have a package that when added to `buildInputs` would pull in rust-related build hooks?
