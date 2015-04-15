From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ihaskell doesn't build on current nixpkgs
Date: Wed, 15 Apr 2015 21:01:00 +0000
Message-ID: <7386.c93568223@nixpkgs.nixlore.dev>
In-Reply-To: <7386@nixpkgs.nixlore.dev>
References: <7386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7386#issuecomment-93568223
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great! AFAICT IHaskell v0.6 removed the profile from the source distribution in favor of jupyter(requires ipython3) and letting ihaskell(lower case) intialize the profile. So IHaskell both as a wrapper and binary is deprecated. I've updated the wrapper to just export a shell script `ihaskell-notebook` in dfc8e5ab05e5bb555000f9af0d58309671dccf4f
