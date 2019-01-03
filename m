From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add nixos cpufreq max min options
Date: Thu, 03 Jan 2019 09:42:48 +0000
Message-ID: <53041.c451094911@nixpkgs.nixlore.dev>
In-Reply-To: <53041@nixpkgs.nixlore.dev>
References: <53041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53041#issuecomment-451094911
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cdepillabout Ah darn. Well I think the normal mkAliasOptionModule should propagate priorities as well, so this is like 1. But this might take a while to test properly with all existing aliases (does it break other things?), so I suggest going with 2 instead for now. We can add the alias back in later.
