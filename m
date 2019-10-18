From: "karolchmist" <karolchmist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] devilutionx: unstable-2019-07-28 -> 0.5.0
Date: Fri, 18 Oct 2019 18:58:06 +0000
Message-ID: <70971.c543888543@nixpkgs.nixlore.dev>
In-Reply-To: <70971@nixpkgs.nixlore.dev>
References: <70971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70971#issuecomment-543888543
X-GitHub-Login: karolchmist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your help @aanderse and @jsamsa . I tried to make sense of how to build it on Darwin, but I gave up because I wasn't sure what I was doing. Even if it builds, I can't test it properly. 

If one day someone is willing to make it work, I'd be happy to help. Until then, I prefer to remove the support for Darwin. It's a niche game, and I don't think anybody cares...

To finish on a positive note: I re-enabled the hardening for the `format` flag, since it passes for the current version of the project.
