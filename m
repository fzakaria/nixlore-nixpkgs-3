From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] No require file
Date: Mon, 07 Apr 2014 15:32:14 +0000
Message-ID: <2160.c39745139@nixpkgs.nixlore.dev>
In-Reply-To: <2160@nixpkgs.nixlore.dev>
References: <2160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2160#issuecomment-39745139
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cgimer is opensource, just amdapp-sdk isn't and it also builds without it.
So correct fixes would be nice not just removing stuff. Also migration
strategy would be nice to have. Nix files are just build instructions, i
don't see where's the problem.
On Apr 7, 2014 5:24 PM, "Shea Levy" notifications@github.com wrote:

> The cgminer commit removed the module.
> 
> @edolstra https://github.com/edolstra can speak better than I to the
> policy, but the point is not specifically about requireFile but rather
> about undistributable proprietary source inputs I believe.
> 
> ## 
> 
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/pull/2160#issuecomment-39744148
> .
