From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.rocm-core: modernize
Date: Fri, 18 Dec 2026 01:33:26 +0000
Message-ID: <571991.c7826988847@nixpkgs.nixlore.dev>
In-Reply-To: <571991@nixpkgs.nixlore.dev>
References: <571991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571991#issuecomment-7826988847
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218013326.UYK89wXiiljqAnu_fg3YHZg1P44l339TBWnMdPwnGlE@z>

What they said. On master 10 is a duplicate of 7 until https://github.com/NixOS/nixpkgs/pull/598757 is merged and won't be the main package until [this](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix#L1776) is changed. You want fixes to go to /7. I'll do a pass to merge them along to /10 later. Believe git rebasing is doing the 'right' thing just a merge or three early.
