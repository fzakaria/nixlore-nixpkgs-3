From: "phile314" <phile314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uhc: Use Stackage LTS 4.1 to build UHC
Date: Fri, 29 Jan 2016 19:15:55 +0000
Message-ID: <12674.c176918976@nixpkgs.nixlore.dev>
In-Reply-To: <12674@nixpkgs.nixlore.dev>
References: <12674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12674#issuecomment-176918976
X-GitHub-Login: phile314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that LTS 5.0 would be better. The problematic package is hashable 1.2.4.0 or newer. The latest LTS with an old enough version of hashable is LTS 4.1, so there is not much choice there.

With this PR/change, the UHC build might lag a bit behind current Stackage/Hackage versions, but I think this is better than having broken UHC builds half of the time.

I updated the PR, added some more comments and disabled hydra builds.
