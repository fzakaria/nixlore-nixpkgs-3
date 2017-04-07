From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing dependency of mendeley on gconftool-2
Date: Fri, 07 Apr 2017 15:18:07 +0000
Message-ID: <24709.c292565654@nixpkgs.nixlore.dev>
In-Reply-To: <24709@nixpkgs.nixlore.dev>
References: <24709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24709#issuecomment-292565654
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm this is a problem, and will look into fixing it. Starting with the GConf stuff--what does installing it accomplish that we're not?

I mean we /could/ include gconf2 in "propagatedUserEnvPkgs" but hopefully that's not necessary.
