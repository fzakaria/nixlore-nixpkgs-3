From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodejs: 0.12.7 -> 4.1.0
Date: Sat, 19 Sep 2015 21:24:23 +0000
Message-ID: <9941.c141708554@nixpkgs.nixlore.dev>
In-Reply-To: <9941@nixpkgs.nixlore.dev>
References: <9941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9941#issuecomment-141708554
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I follow the reasoning etc, and the PR looks good so :+1:.

I would just like this change to be documented in the release notes so people will know to recompile their modules.
(incidentally, npm2nix solves this problem by making nodejs part of the dependency of the modules)
