From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix evaluation of release-20.03-aarch64 jobset
Date: Sat, 28 Mar 2020 10:52:32 +0000
Message-ID: <82886.c605430561@nixpkgs.nixlore.dev>
In-Reply-To: <82886@nixpkgs.nixlore.dev>
References: <82886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82886#issuecomment-605430561
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some prior work on a related topic. When the hydra eval changed we had to apply the conversion to strings on release-19.09 as well:
https://github.com/NixOS/nixpkgs/blob/release-19.09/nixos/release-combined.nix#L47-L149

I tried to be as close to the "old" style definition as possible to make it more familiar and reduce conflicts if we would be cherry-picking changes.

No real opinion just felt like that might be a good piece of information.
