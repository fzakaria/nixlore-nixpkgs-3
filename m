From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fselect: init at 0.6.6
Date: Fri, 08 Nov 2019 15:55:46 +0000
Message-ID: <73044.rc344242244@nixpkgs.nixlore.dev>
In-Reply-To: <73044.patch.3daf6b6d8e70@nixpkgs.nixlore.dev>
References: <73044@nixpkgs.nixlore.dev> <73044.patch.3daf6b6d8e70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73044#discussion_r344242244
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fselect/default.nix b/pkgs/tools/misc/fselect/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  cargoPatches = [ ./cargo-lock.patch ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Find files with SQL-like queries";
> +    homepage = "https://github.com/jhspetersson/fselect";
> +    license = with licenses; [ asl20 /* or */ mit ];
> +    maintainers = [ ];

can you add yourself as the maintainer?
