From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metrics.nix: add nix-env.qaCountDrv metric
Date: Fri, 22 Feb 2019 20:31:58 +0000
Message-ID: <56201.c466537211@nixpkgs.nixlore.dev>
In-Reply-To: <56201@nixpkgs.nixlore.dev>
References: <56201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56201#issuecomment-466537211
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wouldn't it be more meaningful to add the difference instead?

Difference requires context (previous commit? evaluation? on what jobset?) that perhaps is better part of visualization/analysis; metric reports the value at this point.  Which IMO is the way to go.

Or do you mean difference between the two metrics reported here? May have missed your meaning, sorry.
