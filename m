From: "cornservant" <cornservant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tracy: 0.13.1 -> {0.14.1, 0.15.1}
Date: Sun, 22 Nov 2026 14:12:03 +0000
Message-ID: <590887.rc4658445045@nixpkgs.nixlore.dev>
In-Reply-To: <590887.rc4658429939@nixpkgs.nixlore.dev>
References: <590887@nixpkgs.nixlore.dev> <590887.rc4658429939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590887#discussion_r4658445045
X-GitHub-Login: cornservant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261122141203.BDXRnU23rC0xumVFc3RMSFVkE-WQm5WBUqcR9TQGWaM@z>

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1825,6 +1825,8 @@ with pkgs;
>      tracy_0_11
>      tracy_0_12
>      tracy_0_13
> +    tracy_0_14
> +    tracy_0_15

I can drop 0.11 as @davidkern suggested. If you decide that 0.12 should be dropped, I'll do that too.
