From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/generate-config: Don't generate swap devices
Date: Sun, 07 Dec 2014 21:08:54 +0000
Message-ID: <5202.c65955145@nixpkgs.nixlore.dev>
In-Reply-To: <5202@nixpkgs.nixlore.dev>
References: <5202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5202#issuecomment-65955145
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I broke it more with the current changes. Looks like I'm going to
revert to the non deterministic failure setting for now.
On Dec 7, 2014 7:08 AM, "Domen Kožar" notifications@github.com wrote:

> @wkennington https://github.com/wkennington this is still an issue,
> some installer tests are failing :/
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/5202#issuecomment-65940150.
