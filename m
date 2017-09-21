From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] top-level: No `gccCrossStageFinal` needed anymore
Date: Thu, 21 Sep 2017 22:56:44 +0000
Message-ID: <29610.c331304142@nixpkgs.nixlore.dev>
In-Reply-To: <29610@nixpkgs.nixlore.dev>
References: <29610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29610#issuecomment-331304142
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, this only made @edolstra a code owner because of the one-word change in `pkgs/stdenv/cross/default.nix`, a file I wrote. I think there's enough more interesting/controversial PRs of mine needing his attention, so I'm just going to merge now that @dezgeg, the other cross compilation person besides me, has signed off.
