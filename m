From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ihaskell fails at startup
Date: Mon, 28 Sep 2015 05:31:08 +0000
Message-ID: <10074.c143644326@nixpkgs.nixlore.dev>
In-Reply-To: <10074@nixpkgs.nixlore.dev>
References: <10074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10074#issuecomment-143644326
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is because in #9254 I updated IPython/Jupyter to 4.0. From that point on ihaskell should depend on jupyter or the notebook package (not entirely sure which, I'm sure the docs of ihaskell would say) instead of the ipython package.
