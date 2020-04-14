From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ptags: init at 0.3.2
Date: Tue, 14 Apr 2020 02:02:25 +0000
Message-ID: <85112.rc407821628@nixpkgs.nixlore.dev>
In-Reply-To: <85112.patch.6f9d007805d7@nixpkgs.nixlore.dev>
References: <85112@nixpkgs.nixlore.dev> <85112.patch.6f9d007805d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85112#discussion_r407821628
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/ptags/default.nix b/pkgs/development/tools/misc/ptags/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  #   ++ lib.optionals stdenv.isDarwin [ "--target=x86_64-apple-darwin" ];
> +
> +  # Failing for some reason...
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {
> +    description = "A parallel universal-ctags wrapper for git repository";
> +    homepage = https://github.com/dalance/ptags;

Quote for https://github.com/NixOS/rfcs/pull/45
