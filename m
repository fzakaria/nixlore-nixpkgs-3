From: "meditans" <meditans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell package sbv not recognized by ghc and ghci
Date: Sat, 25 Oct 2014 23:28:06 +0000
Message-ID: <4652.c60501054@nixpkgs.nixlore.dev>
In-Reply-To: <4652@nixpkgs.nixlore.dev>
References: <4652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4652#issuecomment-60501054
X-GitHub-Login: meditans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti thanks, I didn't know that I shouldn't import ghc in the function. The problem with `ghcWithPackages` for me is [this error](http://lpaste.net/113215) (if I understood correctly, this problem with collision isn't yet solved by `ghcWithPackages`, and `ghcWithPackagesOld` just chooses a version between the conflicting ones).

However, even without `self.ghc` in `ghcWithPackagesOld, I still get the same error. Where could the error be located?
