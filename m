From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xow: init at 0.2
Date: Tue, 24 Dec 2019 23:13:30 +0000
Message-ID: <76185.rc361231362@nixpkgs.nixlore.dev>
In-Reply-To: <76185.patch.0f642136c945@nixpkgs.nixlore.dev>
References: <76185@nixpkgs.nixlore.dev> <76185.patch.0f642136c945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76185#discussion_r361231362
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/xow/default.nix b/pkgs/misc/drivers/xow/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp xow $out/bin
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/medusalix/xow;

Quoting URLs is preferred nowadays, see https://github.com/NixOS/rfcs/pull/45
