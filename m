From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.web-browser-in-haskell needs webkit
Date: Fri, 22 Oct 2021 01:54:13 +0000
Message-ID: <51857.c949200042@nixpkgs.nixlore.dev>
In-Reply-To: <51857@nixpkgs.nixlore.dev>
References: <51857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51857#issuecomment-949200042
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pennae Thanks for the clarification.

If `webkit` fails to build, and `web-browser-in-haskell` depends on it, then both of those packages should be automatically marked broken the next time haskell-updates is merged in.
