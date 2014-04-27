From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Don't include the haskell version in haskell packages that are libraries and executables
Date: Sun, 27 Apr 2014 03:23:48 +0000
Message-ID: <2400.c41487397@nixpkgs.nixlore.dev>
In-Reply-To: <2400@nixpkgs.nixlore.dev>
References: <2400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2400#issuecomment-41487397
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why doesn't the same argument hold for all haskell packages then, or all packages in nixpkgs for that matter? Lots of packages have variations that matter to how they're used, the current status quo outside of haskell packages seems to be "the expected default has an unadorned name, variations on that will have a special thing appended to the name", can't haskell packages do the same?
