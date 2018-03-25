From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell.packages.ghc841.either doesn't build
Date: Sun, 25 Mar 2018 18:24:14 +0000
Message-ID: <37773.c375991900@nixpkgs.nixlore.dev>
In-Reply-To: <37773@nixpkgs.nixlore.dev>
References: <37773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37773#issuecomment-375991900
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our default version of `either` is at version 5 now. This is why the override stopped working.
