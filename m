From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/52] Drop obsolete versions of Haskell Platform ...
Date: Sat, 08 Nov 2014 15:51:42 +0000
Message-ID: <4894.c62262480@nixpkgs.nixlore.dev>
In-Reply-To: <4894@nixpkgs.nixlore.dev>
References: <4894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4894#issuecomment-62262480
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think having to haskellPlatformPackages for each HP release is useful if you want to check that your package compiles with those HP versions. I don't do that myself often but I believe it could be important for maintainers of more relevant packages.
