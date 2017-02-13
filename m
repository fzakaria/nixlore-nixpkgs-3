From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodestudio: init at 17.1
Date: Mon, 13 Feb 2017 01:14:38 +0000
Message-ID: <22722.rc100711632@nixpkgs.nixlore.dev>
In-Reply-To: <22722.patch.bb728268b5f6@nixpkgs.nixlore.dev>
References: <22722@nixpkgs.nixlore.dev> <22722.patch.bb728268b5f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22722#discussion_r100711632
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/kodestudio/default.nix b/pkgs/applications/editors/kodestudio/default.nix
> @@ -0,0 +1,139 @@
> [...]
> +        Kha and Kore are multimedia frameworks for Haxe and C++ respectively
> +        (with JavaScript coming soon). Using Kha or Kore you can access all
> +        hardware at the lowest possible level in a completely portable way.
> +      '';
> +      homepage = http://kode.tech/;
> +      downloadPage = https://github.com/Kode/KodeStudio/releases;
> +      license = licenses.mit;
> +      maintainers = [ "patternspandemic <patternspandemic@live.com>" ];

Please add a new line to `lib/maintainers.nix` and reference it here, instead of a plain string.
