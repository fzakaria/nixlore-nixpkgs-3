From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] module system: revert "remove types.optionSet", just deprecate
Date: Tue, 05 Mar 2019 00:03:55 +0000
Message-ID: <56857.c469478242@nixpkgs.nixlore.dev>
In-Reply-To: <56857@nixpkgs.nixlore.dev>
References: <56857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56857#issuecomment-469478242
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd much rather see NixOps just cherry-pick the fix in a new release really. My intuition is that the cost of keeping technical debt in nixpkgs for 3 releases will be much higher than the cost of doing a point release for NixOps and getting that in 19.03.

Is there anyone with NixOps commit rights who could take care of that? I've tried getting a hold of someone on https://github.com/NixOS/nixops/pull/1088#issuecomment-469007594 but no replies so far.
