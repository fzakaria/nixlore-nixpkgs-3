From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cordless: init at 2019-06-13
Date: Thu, 11 Jul 2019 07:18:20 +0000
Message-ID: <64609.rc302395150@nixpkgs.nixlore.dev>
In-Reply-To: <64609.patch.b7b4ca4c0432@nixpkgs.nixlore.dev>
References: <64609@nixpkgs.nixlore.dev> <64609.patch.b7b4ca4c0432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64609#discussion_r302395150
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/cordless/default.nix b/pkgs/applications/networking/instant-messengers/cordless/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    longDescription = ''
> +      Cordless is a third party Discord client that runs on the
> +      commandline and aims to have a low memory footprint and
> +      bandwidth consumption.
> +    '';
> +    homepage = https://www.github.com/Bios-Marcel/cordless;
> +    license = licenses.bsd3;
> +    maintainers = [ "Marcel Schramm <marceloschr@googlemail.com>" ];

Do you mind moving this to ``maintainers/maintainer-list.nix``?
