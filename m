From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fixes go 1.1.2 compilation on OSX Maverick
Date: Sun, 17 Nov 2013 22:15:06 +0000
Message-ID: <1231.c28665730@nixpkgs.nixlore.dev>
In-Reply-To: <1231@nixpkgs.nixlore.dev>
References: <1231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1231#issuecomment-28665730
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ah, sorry in that case :) I didn't see there was a separate 1.1-darwin
derivation.
This is actually better than spraying every derivation with lots of
optional darwin flags and tricks.

On Sun, Nov 17, 2013 at 11:11 PM, zimbatm notifications@github.com wrote:

> Are you using another Darwin derivative ? If you're using Linux then
> 1.1.nix is unaffected by that change.
> 
> —
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/pull/1231#issuecomment-28665602
> .
