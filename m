From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildPackages should not know about the top-level targetPlatform
Date: Mon, 26 Feb 2018 22:28:03 +0000
Message-ID: <35543.c368673657@nixpkgs.nixlore.dev>
In-Reply-To: <35543@nixpkgs.nixlore.dev>
References: <35543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35543#issuecomment-368673657
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw, `depsHostHost` would be used by a multi-target GHC for a hard-coded dependency on a binutils or GCC it would use at run-time for compiling TH or compiler plugins it would then itself use. So I hope someday its not contrived (But then again not whether or not its a good idea to hard-code things like that.)
