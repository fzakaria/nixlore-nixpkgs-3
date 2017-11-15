From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: In a nix-shell, ghc should ignore user-installed packages that conflict with nix-installed packages
Date: Wed, 15 Nov 2017 14:08:18 +0000
Message-ID: <31674.c344602552@nixpkgs.nixlore.dev>
In-Reply-To: <31674@nixpkgs.nixlore.dev>
References: <31674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31674#issuecomment-344602552
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti Specifically in a nix-shell though, the whole point is that the nix shell environment should Just Work for building what we want to build. At the very least `--pure` should not be broken by random stuff in the user package env!
