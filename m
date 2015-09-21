From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Build i686 mesa with llvm 3.4
Date: Mon, 21 Sep 2015 20:43:34 +0000
Message-ID: <9983.c142103021@nixpkgs.nixlore.dev>
In-Reply-To: <9983@nixpkgs.nixlore.dev>
References: <9983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9983#issuecomment-142103021
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should try 3.7 before pinning back to 3.4

On Mon, Sep 21, 2015, 13:36 Tomasz Kontusz notifications@github.com wrote:

> This fixes the quake3 test.
> It was suggested in #9471 https://github.com/NixOS/nixpkgs/issues/9471
> that llvm 3.7 might also fix this. Would backporting 3.7 from master be a
> 
> ## better approach? Is this fix good enough for 15.09?
> 
> You can view, comment on, or merge this pull request online at:
> 
>   https://github.com/NixOS/nixpkgs/pull/9983
> Commit Summary
> - Build i686 mesa with llvm 3.4
> 
> File Changes
> - _M_ pkgs/top-level/all-packages.nix
>   https://github.com/NixOS/nixpkgs/pull/9983/files#diff-0 (6)
> 
> Patch Links:
> - https://github.com/NixOS/nixpkgs/pull/9983.patch
> - https://github.com/NixOS/nixpkgs/pull/9983.diff
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/9983.
