From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Logstash 1.4.2
Date: Sun, 20 Jul 2014 16:42:47 +0000
Message-ID: <3323.c49552045@nixpkgs.nixlore.dev>
In-Reply-To: <3323@nixpkgs.nixlore.dev>
References: <3323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3323#issuecomment-49552045
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! Have you tested it and does it work, also with nixos module?
On Jul 20, 2014 5:11 PM, "William Roe" notifications@github.com wrote:

> This pull request upgrades Logstash from 1.3.3 to 1.4.2. The download is
> no longer distributed as a flat JAR file, but as a tarball with wrapper
> 
> ## shell scripts and so on.
> 
> You can merge this Pull Request by running
> 
>   git pull https://github.com/wjlroe/nixpkgs logstash-1.4.2
> 
> Or view, comment on, or merge it at:
> 
>   https://github.com/NixOS/nixpkgs/pull/3323
> Commit Summary
> - Bump Logstash to 1.4.2
> - Install all dirs for logstash
> - License, platforms and maintainer for Logstash
> 
> File Changes
> - _M_ pkgs/tools/misc/logstash/default.nix
>   https://github.com/NixOS/nixpkgs/pull/3323/files#diff-0 (39)
> 
> Patch Links:
> - https://github.com/NixOS/nixpkgs/pull/3323.patch
> - https://github.com/NixOS/nixpkgs/pull/3323.diff
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/3323.
