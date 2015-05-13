From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Reduce hydra errors
Date: Wed, 13 May 2015 15:03:20 +0000
Message-ID: <7830.c101705856@nixpkgs.nixlore.dev>
In-Reply-To: <7830@nixpkgs.nixlore.dev>
References: <7830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7830#issuecomment-101705856
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, that's what I mean by propagate. Can you give a realistic example where exception catching in in release-lib.nix won't have this problem? Where one job is allowed to have exceptions and is ignored if so, but others that depend on it aren't and are reported?
