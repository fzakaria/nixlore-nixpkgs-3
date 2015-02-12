From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/consul: fix on containers
Date: Thu, 12 Feb 2015 18:21:37 +0000
Message-ID: <6316.c74123037@nixpkgs.nixlore.dev>
In-Reply-To: <6316@nixpkgs.nixlore.dev>
References: <6316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6316#issuecomment-74123037
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about a conditional if boot.iscontainer is set? I've been actually
needing this functionality when I have interfaces come and go.
On Feb 12, 2015 10:16 AM, "Jaka Hudoklin" notifications@github.com wrote:

> ## do not depend on network devices, containers do not have them
> 
> You can view, comment on, or merge this pull request online at:
> 
>   https://github.com/NixOS/nixpkgs/pull/6316
> Commit Summary
> - nixos/consul: fix on containers
> 
> File Changes
> - _M_ nixos/modules/services/networking/consul.nix
>   https://github.com/NixOS/nixpkgs/pull/6316/files#diff-0 (6)
> 
> Patch Links:
> - https://github.com/NixOS/nixpkgs/pull/6316.patch
> - https://github.com/NixOS/nixpkgs/pull/6316.diff
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/6316.
