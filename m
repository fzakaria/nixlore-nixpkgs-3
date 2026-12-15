From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tunnelblick-bin: init at 10.0.3
Date: Tue, 15 Dec 2026 21:19:49 +0000
Message-ID: <601064.rc4936967750@nixpkgs.nixlore.dev>
In-Reply-To: <601064.patch.5406e37d0b9b@nixpkgs.nixlore.dev>
References: <601064@nixpkgs.nixlore.dev> <601064.patch.5406e37d0b9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601064#discussion_r4936967750
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tunnelblick-bin/package.nix b/pkgs/by-name/tu/tunnelblick-bin/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    homepage = "https://tunnelblick.net";
> +    mainProgram = "tunnelblick";
> +    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
> +    platforms = lib.platforms.darwin;
> +    license = lib.licenses.gpl2Only;
> +    maintainers = [ lib.maintainers.samemrecebi ];
> +  };
> +})

(blocking) please add a changelog
