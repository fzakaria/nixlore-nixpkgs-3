From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add dontUse$framework$phase to buildRustPackage and friends
Date: Wed, 07 Aug 2019 16:01:46 +0000
Message-ID: <66148.c519161852@nixpkgs.nixlore.dev>
In-Reply-To: <66148@nixpkgs.nixlore.dev>
References: <66148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66148#issuecomment-519161852
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So you mean, we would have a package that when added to buildInputs would pull in rust-related build hooks?

Um not sure about that.

I was thinking at least having them as parameters to `buildRustPackage`?
