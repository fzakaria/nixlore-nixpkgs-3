From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang calls readlink on PATH
Date: Fri, 05 Jun 2015 22:33:04 +0000
Message-ID: <6447.c109466673@nixpkgs.nixlore.dev>
In-Reply-To: <6447@nixpkgs.nixlore.dev>
References: <6447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6447#issuecomment-109466673
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had stopped using GHC from `haskellPackages`, but I gave it a shot again today and see that this is still a problem. I don't think I've seen the `@coreutils@` syntax before, so I'd probably get it wrong, but if this isn't going to be fixed in a wider way, perhaps the quick(er) fix is appropriate?
