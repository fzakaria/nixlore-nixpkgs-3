From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fastflowlm: init at 1.0.16
Date: Tue, 01 Dec 2026 16:02:21 +0000
Message-ID: <513841.rc4756997835@nixpkgs.nixlore.dev>
In-Reply-To: <513841.rc3708095624@nixpkgs.nixlore.dev>
References: <513841@nixpkgs.nixlore.dev> <513841.rc3708095624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513841#discussion_r4756997835
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261201160221.EPmv4iamUkQXAhg9PvGreqGTW3Z7uNpIskCw4AQg-gI@z>

> diff --git a/pkgs/by-name/fa/fastflowlm/package.nix b/pkgs/by-name/fa/fastflowlm/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +      unfree
> +    ];
> +    maintainers = with lib.maintainers; [ JohnMolotov ];
> +    platforms = [ "x86_64-linux" ];
> +    mainProgram = "flm";
> +    sourceProvenance = with lib.sourceTypes; [
> +      fromSource
> +      binaryNativeCode

Can you make this change please?
