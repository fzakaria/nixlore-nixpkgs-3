From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] odin4: init at 7.3.1
Date: Fri, 27 Nov 2026 03:29:00 +0000
Message-ID: <593936.rc4715393199@nixpkgs.nixlore.dev>
In-Reply-To: <593936.patch.54260b3bb238@nixpkgs.nixlore.dev>
References: <593936@nixpkgs.nixlore.dev> <593936.patch.54260b3bb238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593936#discussion_r4715393199
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261127032900.7Z8mHJx4kyvExI3YzidWYapmY3W78xmMoSmSZyufMOA@z>

> diff --git a/pkgs/by-name/od/odin4/package.nix b/pkgs/by-name/od/odin4/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "odin4 is a flash tool for Samsung devices";
> +    homepage = "https://github.com/Llucs/odin4";
> +    license = lib.licenses.asl20;
> +    mainProgram = finalAttrs.pname;

Can you just set this too odin4.
