From: "rlupton20" <rlupton20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signify: init at v24
Date: Wed, 24 Oct 2018 23:00:34 +0000
Message-ID: <48927.rc227987914@nixpkgs.nixlore.dev>
In-Reply-To: <48927.rc227719980@nixpkgs.nixlore.dev>
References: <48927@nixpkgs.nixlore.dev> <48927.rc227719980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48927#discussion_r227987914
X-GitHub-Login: rlupton20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/signify/default.nix b/pkgs/tools/security/signify/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  preInstall = ''
> +    export PREFIX=$out
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "OpenBSD signing tool";
> +    longDescription = ''
> +      OpenBSDs signing tool.

I decided to embellish the long description to add more detail, since that was my original intention.
