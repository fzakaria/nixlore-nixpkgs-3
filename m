From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] urserver: init at 3.6.0.745
Date: Sun, 09 Aug 2020 18:09:56 +0000
Message-ID: <87369.rc467612254@nixpkgs.nixlore.dev>
In-Reply-To: <87369.rc467559367@nixpkgs.nixlore.dev>
References: <87369@nixpkgs.nixlore.dev> <87369.rc467559367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87369#discussion_r467612254
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/urserver/default.nix b/pkgs/servers/urserver/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    stdenv.cc.cc.lib
> +    bluez
> +    libX11
> +    libXtst
> +    makeWrapper

See above.
