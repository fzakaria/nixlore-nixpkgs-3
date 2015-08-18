From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: apply four security fixes from upstream
Date: Tue, 18 Aug 2015 19:45:08 +0000
Message-ID: <9325.c132329883@nixpkgs.nixlore.dev>
In-Reply-To: <9325@nixpkgs.nixlore.dev>
References: <9325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9325#issuecomment-132329883
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lgtm, what's wrong with glibc 2.22 locales and is there a branch I can test
against?

On Tue, Aug 18, 2015, 12:03 Vladimír Čunát notifications@github.com wrote:

> Fixes CVE-2014-8121, CVE-2015-1781 and two unnumbered problems
> (apparently). All these commits should be contained in the 2.22 release,
> but we don't want that yet due to unresolved locale incompatibilities.
> 
> I hate to cause another mass rebuild for the release, but glibc CVEs look
> 
> ## like a good-enough reason. Any thoughts?
> 
> You can view, comment on, or merge this pull request online at:
> 
>   https://github.com/NixOS/nixpkgs/pull/9325
> Commit Summary
> - glibc: apply four security fixes from upstream
> 
> File Changes
> - _M_ pkgs/development/libraries/glibc/common.nix
>   https://github.com/NixOS/nixpkgs/pull/9325/files#diff-0 (5)
> - _A_ pkgs/development/libraries/glibc/cve-2014-8121.patch
>   https://github.com/NixOS/nixpkgs/pull/9325/files#diff-1 (230)
> - _A_ pkgs/development/libraries/glibc/cve-2015-1781.patch
>   https://github.com/NixOS/nixpkgs/pull/9325/files#diff-2 (27)
> - _A_ pkgs/development/libraries/glibc/security-4a28f4d5.patch
>   https://github.com/NixOS/nixpkgs/pull/9325/files#diff-3 (53)
> - _A_ pkgs/development/libraries/glibc/security-bdf1ff05.patch
>   https://github.com/NixOS/nixpkgs/pull/9325/files#diff-4 (39)
> 
> Patch Links:
> - https://github.com/NixOS/nixpkgs/pull/9325.patch
> - https://github.com/NixOS/nixpkgs/pull/9325.diff
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/9325.
