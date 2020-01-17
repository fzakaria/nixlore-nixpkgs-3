From: "SRGOM" <SRGOM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/onedrive: init
Date: Fri, 17 Jan 2020 15:31:40 +0000
Message-ID: <77734.rc367995017@nixpkgs.nixlore.dev>
In-Reply-To: <77734.rc367870135@nixpkgs.nixlore.dev>
References: <77734@nixpkgs.nixlore.dev> <77734.rc367870135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77734#discussion_r367995017
X-GitHub-Login: SRGOM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/onedrive.nix b/nixos/modules/programs/onedrive.nix
> @@ -0,0 +1,73 @@
> [...]
> +		map
> +			( st:{ name = st; value = st + ".target" ; } )
> +			systemdTargetList
> +	);
> +
> +
> +in {
> +  options.programs.onedrive = {

I addressed your comment.
