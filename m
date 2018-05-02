From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell: Setup.hs should not be compiled with the same pkgdb as the package itself
Date: Wed, 02 May 2018 13:44:06 +0000
Message-ID: <39646.c385982205@nixpkgs.nixlore.dev>
In-Reply-To: <39646@nixpkgs.nixlore.dev>
References: <39646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39646#issuecomment-385982205
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti so what? The vast majority of those don't have custom setups so it would be the same derivation—I'd expect this change to *improve* build times.

Even if it didn't, this is still the correct thing to do given cross and setup depends in general, and I'd like to see it happen. Finer grained caching > fewer derivations has a point of agreement amongst everyone I've talked to.
