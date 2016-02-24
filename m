From: "aavogt" <aavogt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Weird ld failure on haskell-folds
Date: Wed, 24 Feb 2016 19:56:17 +0000
Message-ID: <3526.c188430130@nixpkgs.nixlore.dev>
In-Reply-To: <3526@nixpkgs.nixlore.dev>
References: <3526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3526#issuecomment-188430130
X-GitHub-Login: aavogt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, the disableSplitObjs workaround is still needed (ghc-7.10.2 here), but is missing from nixpkgs. Another way to avoid the bug is to rename the modules that have a `'` in them to something else.
