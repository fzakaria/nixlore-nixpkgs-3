From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] man-db love
Date: Sun, 30 Aug 2015 20:14:17 +0000
Message-ID: <9554.c136180287@nixpkgs.nixlore.dev>
In-Reply-To: <9554@nixpkgs.nixlore.dev>
References: <9554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9554#issuecomment-136180287
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd prefer if we kept sysconfdir so you could have a system configuration
for man-db and then add something to NixOS to support that.

On Sun, Aug 30, 2015, 07:02 Marius Bakke notifications@github.com wrote:

> The default configuration did not work at all for me, so decided to do a
> clean implementation. The biggest change is that it now uses the default
> man-db.conf rather than a non-existent /etc/man-db.conf. Also doCheck has
> been enabled.
> 
> Stole the runtime dependency tricks from Guix (are we allowed to say that
> 
> ## word?). Eventually I think man-db should become default.
> 
> You can view, comment on, or merge this pull request online at:
> 
>   https://github.com/NixOS/nixpkgs/pull/9554
> Commit Summary
> - man-db: fully qualify run-time dependencies
> 
> File Changes
> - _M_ pkgs/tools/misc/man-db/default.nix
>   https://github.com/NixOS/nixpkgs/pull/9554/files#diff-0 (24)
> 
> Patch Links:
> - https://github.com/NixOS/nixpkgs/pull/9554.patch
> - https://github.com/NixOS/nixpkgs/pull/9554.diff
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/9554.
