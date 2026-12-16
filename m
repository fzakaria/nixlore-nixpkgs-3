From: "NotHr" <NotHr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zasper: init at 2.3.1
Date: Wed, 16 Dec 2026 17:33:48 +0000
Message-ID: <598685.rc4950325811@nixpkgs.nixlore.dev>
In-Reply-To: <598685.rc4950276402@nixpkgs.nixlore.dev>
References: <598685@nixpkgs.nixlore.dev> <598685.rc4950276402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598685#discussion_r4950325811
X-GitHub-Login: NotHr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216173348.r6C8ASPdA2SeO2qk2htkH9eQxAgyhi4d7oHOW23oItQ@z>

> diff --git a/pkgs/by-name/za/zasper/package.nix b/pkgs/by-name/za/zasper/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +  };
> +
> +  preBuild = ''
> +    cp -r ${finalAttrs.ui} ui/build
> +    chmod -R u+w ui/build
> +  '';
> +
> +  # Test helper binary, should not be installed.

applied thank you so much for your time
