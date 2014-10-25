From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell: Unset `GHC_PACKAGE_PATH` after `$buildPhase`
Date: Sat, 25 Oct 2014 13:27:58 +0000
Message-ID: <3721.c60482881@nixpkgs.nixlore.dev>
In-Reply-To: <3721@nixpkgs.nixlore.dev>
References: <3721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3721#issuecomment-60482881
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What do we do about this issue? My understanding is that unsetting `GHC_PACKAGE_PATH` would do the trick for some packages, but it would cause trouble for others, so it doesn't seem like a change we can make to the global builder. Is that right?
