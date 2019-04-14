From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Significant number of Haskell packages unnecessarily marked as broken in 19.03
Date: Sun, 14 Apr 2019 13:27:17 +0000
Message-ID: <59409.c482976010@nixpkgs.nixlore.dev>
In-Reply-To: <59409@nixpkgs.nixlore.dev>
References: <59409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59409#issuecomment-482976010
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose a more correct way of phasing this would have been rather "newly marked as broken". The point being that this seems to be a change and one that makes it a fair bit harder to use Haskell packages on a one-off basis. Previously it was very easy to apply `haskell.lib.doJailbreak` and the result would usually work. As far as I know there is no analogous combinator to unmark a package as broken. Perhaps we should add one.
