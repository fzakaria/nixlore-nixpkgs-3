From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/generate-config: Don't generate swap devices
Date: Wed, 03 Dec 2014 17:47:09 +0000
Message-ID: <5202.c65454234@nixpkgs.nixlore.dev>
In-Reply-To: <5202@nixpkgs.nixlore.dev>
References: <5202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5202#issuecomment-65454234
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ultimately don't want to obsolete it, just remove it until systems fixes
the regression. Maybe the better approach is to handle this for the
installer tests only since people don't generally depend on swap.target
 On Dec 3, 2014 9:43 AM, "Domen Kožar" notifications@github.com wrote:

> We should also mark the option as obsolete in renames.nix
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/5202#issuecomment-65453573.
