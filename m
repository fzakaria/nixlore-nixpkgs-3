From: "neilmayhew" <neilmayhew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.download-curl needs to use a new revision
Date: Fri, 04 Nov 2016 23:01:41 +0000
Message-ID: <20141.c258568252@nixpkgs.nixlore.dev>
In-Reply-To: <20141@nixpkgs.nixlore.dev>
References: <20141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20141#issuecomment-258568252
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti Thanks, that's helpful. I can wait that long.

I'm curious to know, though, why the breakage wasn't detected before. I assume the `download-curl` derivation hasn't been building since the upgrade of `tagsoup` in July. Do we just ignore breakages like this, and wait for someone to decide to do something about it? I imagine a lot of Hackage packages are broken at any one time, due to the widespread fragility of upper bounds.
