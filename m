From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add ZNC module
Date: Wed, 14 May 2014 21:48:41 +0000
Message-ID: <2582.c43142191@nixpkgs.nixlore.dev>
In-Reply-To: <2582@nixpkgs.nixlore.dev>
References: <2582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2582#issuecomment-43142191
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

User implementation is going to get changed and hashes of usernamed are
going to be used as user ids. Current implementation for user ids is only
temporary.
On May 8, 2014 10:32 PM, "Alex Berg" notifications@github.com wrote:

> I'm running a ZNC server on my NixOS machine. I'd like to move it into a
> module, which uses systemd to start and manage it.
> 
> How does this module look? I'm curious to hear about my creating a user
> and group, and about the uid and gid for those. Are we really managing a
> central list of these ids? That list says that there's a max of ~300 ids.
> 
> ## Is that right? This doesn't seem like a sustainable thing.
> 
> You can merge this Pull Request by running
> 
>   git pull https://github.com/chexxor/nixpkgs feature/add-znc-module
> 
> Or view, comment on, or merge it at:
> 
>   https://github.com/NixOS/nixpkgs/pull/2582
> Commit Summary
> - Add znc to module-list.nix
> - Create znc.nix
> 
> File Changes
> - _M_ nixos/modules/module-list.nixhttps://github.com/NixOS/nixpkgs/pull/2582/files#diff-0(1)
> - _A_ nixos/modules/services/networking/znc.nixhttps://github.com/NixOS/nixpkgs/pull/2582/files#diff-1(91)
> 
> Patch Links:
> - https://github.com/NixOS/nixpkgs/pull/2582.patch
> - https://github.com/NixOS/nixpkgs/pull/2582.diff
> 
> —
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/pull/2582
> .
