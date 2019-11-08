From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fselect: init at 0.6.6
Date: Fri, 08 Nov 2019 15:55:25 +0000
Message-ID: <73044.rc344242077@nixpkgs.nixlore.dev>
In-Reply-To: <73044.patch.3daf6b6d8e70@nixpkgs.nixlore.dev>
References: <73044@nixpkgs.nixlore.dev> <73044.patch.3daf6b6d8e70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73044#discussion_r344242077
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fselect/default.nix b/pkgs/tools/misc/fselect/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    repo = "fselect";
> +    rev = version;
> +    sha256 = "0lwh0qcyy9hmkxijlhp0inznrb0ibw1wcnnlqfxc71y4ar42f165";
> +  };
> +
> +  cargoSha256 = "0s7yld3cwmyfdsqwcipc2l07xx5qn3knjmh4bbnjmnxiygaiszx9";
> +
> +  cargoPatches = [ ./cargo-lock.patch ];

is it possible to ask upstream to make a new release? the patch file is rather large and probably the result of upstream not checking in the latest version of it.
