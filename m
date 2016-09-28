From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Removing generated Emacs packages
Date: Wed, 28 Sep 2016 16:30:49 +0000
Message-ID: <18934.c250221248@nixpkgs.nixlore.dev>
In-Reply-To: <18934@nixpkgs.nixlore.dev>
References: <18934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18934#issuecomment-250221248
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel I think we should close this, and open a "emacsPackages ->
emacsPackagesNg" issue instead.

I propose merging the following as a start (it deprecates the use of callPackage in
emacsPackages, really, but prints a long-ish warning)

https://github.com/NixOS/nixpkgs/compare/release-16.09...oxij:rework/deprecate-emacsPackages?expand=1
