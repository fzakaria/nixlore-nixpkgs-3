From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flip arguments in `haskell.lib`
Date: Fri, 16 Oct 2020 14:58:25 +0000
Message-ID: <37177.c710098373@nixpkgs.nixlore.dev>
In-Reply-To: <37177@nixpkgs.nixlore.dev>
References: <37177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37177#issuecomment-710098373
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've opened a PR which adds `lib-flipped` to `haskell`: https://github.com/NixOS/nixpkgs/pull/100732, as well as a little tool to do the flipping (much easier than going through 16 definitions by hand: https://github.com/expipiplus1/nix-flipper
