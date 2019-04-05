From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vdirsyncerStable: init at 0.16.7
Date: Fri, 05 Apr 2019 14:31:15 +0000
Message-ID: <59010.rc272614256@nixpkgs.nixlore.dev>
In-Reply-To: <59010.patch.12fb4154c5bf@nixpkgs.nixlore.dev>
References: <59010@nixpkgs.nixlore.dev> <59010.patch.12fb4154c5bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59010#discussion_r272614256
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/vdirsyncer/stable.nix b/pkgs/tools/misc/vdirsyncer/stable.nix
> @@ -0,0 +1,55 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    homepage = https://github.com/pimutils/vdirsyncer;
> +    description = "Synchronize calendars and contacts";
> +    platforms = platforms.all;
> +    license = licenses.mit;
> +  };

According to https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#submitting-changes, a maintainer is required.
