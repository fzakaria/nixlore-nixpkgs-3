From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-cryptonite does not work on older CPUs
Date: Tue, 16 Mar 2021 07:53:29 +0000
Message-ID: <81915.c800038280@nixpkgs.nixlore.dev>
In-Reply-To: <81915@nixpkgs.nixlore.dev>
References: <81915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81915#issuecomment-800038280
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think if we don't have anything better we can maybe implement the most minimal change. Keep the default as as but make the this easy to override as https://github.com/NixOS/nixpkgs/issues/81915#issuecomment-596040252

This won't prevent random hydra failures but at least we will have some mechanism in place for users affected by this (at the cost of recompilation on their side) and a way to change the default if it because bigger problem.
