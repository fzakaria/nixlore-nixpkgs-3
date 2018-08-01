From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Run patchShebangs function also in patchPhase
Date: Wed, 01 Aug 2018 14:37:33 +0000
Message-ID: <5368.c409597845@nixpkgs.nixlore.dev>
In-Reply-To: <5368@nixpkgs.nixlore.dev>
References: <5368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5368#issuecomment-409597845
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, maybe that would be easiest. I might still want to make something like ```patchShebangsBuildHook``` or something, but it probably wouldn't be added by default.
