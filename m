From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos.python35Packages.jupyter collides with itself (or its dependencies)
Date: Sat, 04 Mar 2017 09:44:02 +0000
Message-ID: <23466.c284140635@nixpkgs.nixlore.dev>
In-Reply-To: <23466@nixpkgs.nixlore.dev>
References: <23466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23466#issuecomment-284140635
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I meant `packageOverrides` in `~/.nixpkgs/config.nix` in general.  For a newcomer this is not obvious, i was reaching for the `pip`.  I will think about a PR.
