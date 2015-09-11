From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quassel: Start after its databases
Date: Fri, 11 Sep 2015 22:03:55 +0000
Message-ID: <9805.c139671338@nixpkgs.nixlore.dev>
In-Reply-To: <9805@nixpkgs.nixlore.dev>
References: <9805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9805#issuecomment-139671338
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This assumes that the database is running on the same system and that
quassel can't deal with an outage of the database. This should really be
handled upstream in quassel if it is really an issue but it should be an
okay temporary workaround.

On Fri, Sep 11, 2015, 14:46 Mathnerd314 notifications@github.com wrote:

> ## Like in https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=701943
> 
> You can view, comment on, or merge this pull request online at:
> 
>   https://github.com/NixOS/nixpkgs/pull/9805
> Commit Summary
> - quassel: Start after its databases
> 
> File Changes
> - _M_ nixos/modules/services/networking/quassel.nix
>   https://github.com/NixOS/nixpkgs/pull/9805/files#diff-0 (3)
> 
> Patch Links:
> - https://github.com/NixOS/nixpkgs/pull/9805.patch
> - https://github.com/NixOS/nixpkgs/pull/9805.diff
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/9805.
