From: "lverns" <lverns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No man page for GHC
Date: Sun, 25 Dec 2016 04:45:55 +0000
Message-ID: <20281.c269110071@nixpkgs.nixlore.dev>
In-Reply-To: <20281@nixpkgs.nixlore.dev>
References: <20281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20281#issuecomment-269110071
X-GitHub-Login: lverns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the previous issue you mentioned, it does look like a regression. However, I can see that the old documentation was built using docbook, but the [list of tools to build GHC](https://ghc.haskell.org/trac/ghc/wiki/Building/Preparation/Tools) doesn't mention docbook, but _does_ mention sphinx. 

So it isn't quite just a matter of applying the old fix to the new version. At least, that didn't do it for me.
