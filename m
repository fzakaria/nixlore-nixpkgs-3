From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] AIDA-X: init at 1.1.1
Date: Sat, 02 Jan 2027 14:36:21 +0000
Message-ID: <610497.rc5122830693@nixpkgs.nixlore.dev>
In-Reply-To: <610497.patch.7eea3d6e43f5@nixpkgs.nixlore.dev>
References: <610497@nixpkgs.nixlore.dev> <610497.patch.7eea3d6e43f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610497#discussion_r5122830693
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270102143621.Dh_2xrbGQjB3l5_SOEsmo4XEZ39to-4pMYgovowh8Ew@z>

> diff --git a/pkgs/by-name/ai/aida-x/package.nix b/pkgs/by-name/ai/aida-x/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +    alsa-lib
> +    libGL
> +    libx11
> +    libxcursor
> +    libxext
> +    libxrandr
> +  ];
> +

please add `doCheck = true;` and `nativeInstallCheckInputs = [ versionCheckHook ];`
