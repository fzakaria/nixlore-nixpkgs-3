From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Introduce DWARF-enabled Haskell package set
Date: Sat, 15 Dec 2018 19:15:46 +0000
Message-ID: <51987.c447591343@nixpkgs.nixlore.dev>
In-Reply-To: <51987@nixpkgs.nixlore.dev>
References: <51987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51987#issuecomment-447591343
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you looked at separate-debug-info.sh? 

https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/setup-hooks/separate-debug-info.sh

It would put debug info into a separate output. That would avoid the additional package set.
