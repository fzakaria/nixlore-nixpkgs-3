From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: Consolidate platform configurations (used for crossSystem)
Date: Mon, 29 May 2017 22:54:23 +0000
Message-ID: <26037.rc118991781@nixpkgs.nixlore.dev>
In-Reply-To: <26037.rc118369650@nixpkgs.nixlore.dev>
References: <26037@nixpkgs.nixlore.dev> <26037.rc118369650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26037#discussion_r118991781
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/platforms.nix b/lib/systems/platforms.nix
> @@ -255,6 +255,7 @@ rec {
>        arch = "armv6";
>        fpu = "vfp";
>        float = "hard";
> +      abi = "aapcs-linux";

I'm going to add that commented out, for someone else that actually knows about raspberry pis to triage.
