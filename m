From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Use jailbreak to deal with over-specified version restrictions in Cabal builds
Date: Sat, 08 Sep 2012 12:55:36 +0000
Message-ID: <124.c8387312@nixpkgs.nixlore.dev>
In-Reply-To: <124@nixpkgs.nixlore.dev>
References: <124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124#issuecomment-8387312
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aszlig,

> maybe it would make more sense to explicitly specify, from which dependency you want to remove the version, or even going further, and being able to change the version boundary instead of removing it completely?

why do you think that feature would be useful? I wrote the jailbreak program specifically so that I _don't_ have to specify those dependencies individually. If anyone wants to do that, then using `sed` works just fine, IMHO.
