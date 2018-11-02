From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jq: 1.5 -> 1.6 (!!!!)
Date: Fri, 02 Nov 2018 19:15:12 +0000
Message-ID: <49649.c435480952@nixpkgs.nixlore.dev>
In-Reply-To: <49649@nixpkgs.nixlore.dev>
References: <49649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49649#issuecomment-435480952
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In-tree uses of the utility appear to be mostly in update scripts
which IMO are lower priority than build breakage or broken packages :).

On Fri, 02 Nov 2018 19:01:34 +0000 (UTC), GrahamC of Borg <notifications@github.com> wrote:
>
> Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49649&attempt_id=c5bff602-f2b2-4432-b1e1-71f0a65fea94)
>
> Attempted: jq
>
> Partial log (click to expand)

>
> ```
> # XFAIL: 0
> # FAIL:  0
> # XPASS: 0
> # ERROR: 0
> ============================================================================
> make[4]: Leaving directory '/private/tmp/nix-build-jq-1.6.drv-0/jq-1.6'
> make[3]: Leaving directory '/private/tmp/nix-build-jq-1.6.drv-0/jq-1.6'
> make[2]: Leaving directory '/private/tmp/nix-build-jq-1.6.drv-0/jq-1.6'
> make[1]: Leaving directory '/private/tmp/nix-build-jq-1.6.drv-0/jq-1.6'
> /nix/store/qpi120f4406yjg39k2imd10zjqa3bvdd-jq-1.6-bin
> ```
>
>
>
>
> --
> You are receiving this because you authored the thread.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/49649#issuecomment-435458846Non-text part: text/html
