From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unfree software is unintuitively hidden for new users
Date: Tue, 12 Feb 2019 06:02:36 +0000
Message-ID: <17126.c462628055@nixpkgs.nixlore.dev>
In-Reply-To: <17126@nixpkgs.nixlore.dev>
References: <17126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17126#issuecomment-462628055
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> disagreeing for highly individualized reasons

… which happen to be well-aligned between those disagreeing. Maybe they are not so individualised.

As for approaches to policy — running `nix-serve` on an externally accessible machine is probably illegal if you have some of the unfree packages installed (because that would be distributing modified versions); server users are a large fraction of developers of Nixpkgs (maybe even a majority depending on how you count), and probably a significant fraction of all users of Nixpkgs. «Using the full range of Nix tooling is a legal liability for our target market» is _also_ not a good policy.
