From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fastflowlm: init at 1.0.16
Date: Mon, 03 Aug 2026 22:25:43 +0000
Message-ID: <513841.rc3708095624@nixpkgs.nixlore.dev>
In-Reply-To: <513841.patch.d70e4119b533@nixpkgs.nixlore.dev>
References: <513841@nixpkgs.nixlore.dev> <513841.patch.d70e4119b533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513841#discussion_r3708095624
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260803222543.Vpt5v1s5wUhhmLl9DLq1QfzlBas-d6OjhczUIr9vdX0@z>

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

This is for the NPU kernels right, I wonder if they are binaryFirmware or binaryNativeCode.
