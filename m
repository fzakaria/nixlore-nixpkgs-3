From: "chisui" <chisui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell.packages.ghc841.either doesn't build
Date: Sun, 25 Mar 2018 18:14:11 +0000
Message-ID: <37773.c375991156@nixpkgs.nixlore.dev>
In-Reply-To: <37773@nixpkgs.nixlore.dev>
References: <37773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37773#issuecomment-375991156
X-GitHub-Login: chisui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti wouldn't reverting the change make it use version 4.5 again? The point of the PR was to bump the version of `either` to 5.
