From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packet: init at 20161215-2b8f07a
Date: Tue, 17 Jan 2017 21:37:08 +0000
Message-ID: <21951.rc96516549@nixpkgs.nixlore.dev>
In-Reply-To: <21951.patch.ad9b6a10c616@nixpkgs.nixlore.dev>
References: <21951@nixpkgs.nixlore.dev> <21951.patch.ad9b6a10c616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21951#discussion_r96516549
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/packet/default.nix b/pkgs/development/tools/packet/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  };
> +
> +  goDeps = ./deps.nix;
> +
> +  meta = {
> +    description = "a CLI tool to manage packet.net services";
> +    homepage = https://github.com/ebsarr/packet;
> +    license = stdenv.lib.licenses.MIT;

`licenses.mit`
