From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Port over Haskell fixes relating to Darwin to NG
Date: Thu, 05 Feb 2015 09:56:25 +0000
Message-ID: <6162.c73020863@nixpkgs.nixlore.dev>
In-Reply-To: <6162@nixpkgs.nixlore.dev>
References: <6162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6162#issuecomment-73020863
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jwiegley, if `install_name_tool` complains that the search path we're trying to set is already configured for the generated executable, then maybe we don't have to run `installl_name_tool` any more at all? Do the builds work if you leave that phase out entirely?

Maybe be behavior differs between GHC 7.6.x, 7.8.x and 7.10.x?
