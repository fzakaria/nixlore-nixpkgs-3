From: "wildsebastian" <wildsebastian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cabal2nix broken on darwin
Date: Mon, 05 Nov 2018 14:56:07 +0000
Message-ID: <49781.c435904205@nixpkgs.nixlore.dev>
In-Reply-To: <49781@nixpkgs.nixlore.dev>
References: <49781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49781#issuecomment-435904205
X-GitHub-Login: wildsebastian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We discussed the issue on the nix-darwin irc yesterday. This should be fixed by #49768. It not only happens on the latest beta of macOS, but also 10.13 as well as the stable 10.14 and 10.14.1.
