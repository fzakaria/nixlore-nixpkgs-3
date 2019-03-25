From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jadx: init at 0.9.0
Date: Mon, 25 Mar 2019 17:18:02 +0000
Message-ID: <58232.rc268758712@nixpkgs.nixlore.dev>
In-Reply-To: <58232.patch.0ed49bb48e43@nixpkgs.nixlore.dev>
References: <58232@nixpkgs.nixlore.dev> <58232.patch.0ed49bb48e43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58232#discussion_r268758712
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/jadx-bin/default.nix b/pkgs/tools/security/jadx-bin/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    description = "Dex to Java decompiler";
> +    homepage    = "https://github.com/skylot/jadx";
> +    license     = licenses.asl20;
> +    platforms   = platforms.unix;
> +    maintainers = [ maintainers.artemist ];
> +  };
> +
> +    src = fetchurl {

I think that gets you the source, not the binary. I haven't been able to build from source yet.
