From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add nixos cpufreq max min options
Date: Thu, 03 Jan 2019 11:36:57 +0000
Message-ID: <53041.c451119643@nixpkgs.nixlore.dev>
In-Reply-To: <53041@nixpkgs.nixlore.dev>
References: <53041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53041#issuecomment-451119643
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil Okay, sounds good.  I'll go ahead and send two pull requests:

1. A PR to temporarily remove the `powerManagement.cpufreq.governor` alias.
2. A PR to change `mkAliasOptionModule` to propagate priorities.

If we are able to successfully merge 2, then I'll send a third PR adding back the `powerManagement.cpufreq.governor` alias.
