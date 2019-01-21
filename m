From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Tegola v0.8.1
Date: Mon, 21 Jan 2019 21:21:35 +0000
Message-ID: <54087.rc249581714@nixpkgs.nixlore.dev>
In-Reply-To: <54087.patch.74c1f42418ed@nixpkgs.nixlore.dev>
References: <54087@nixpkgs.nixlore.dev> <54087.patch.74c1f42418ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54087#discussion_r249581714
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/tegola/default.nix b/pkgs/servers/tegola/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    maintainers = with maintainers; [ ingenieroariel ];
> +    platforms = platforms.unix;
> +    license = licenses.mit;
> +  };
> +
> +}
> +
> +

extra spaces in the end
