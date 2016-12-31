From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vultr: init at 1.12.0
Date: Sat, 31 Dec 2016 16:07:10 +0000
Message-ID: <21551.rc94275228@nixpkgs.nixlore.dev>
In-Reply-To: <21551.patch.bd0595ea8026@nixpkgs.nixlore.dev>
References: <21551@nixpkgs.nixlore.dev> <21551.patch.bd0595ea8026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21551#discussion_r94275228
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/vultr/default.nix b/pkgs/development/tools/vultr/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  };
> +
> +  meta = {
> +    description = "A command line tool for Vultr services, a provider for cloud virtual private servers";
> +    homepage = "https://github.com/JamesClonk/vultr";
> +    license = stdenv.lib.licenses.mit;
> +    platforms = stdenv.lib.platforms.all;
> +    maintainer = [ stdenv.lib.maintainers.eathmer ];

`s,maintainer,maintainers,`, I think.
