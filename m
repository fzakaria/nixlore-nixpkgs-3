From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: add systemd-importd
Date: Mon, 21 Oct 2019 07:58:32 +0000
Message-ID: <70352.rc336879957@nixpkgs.nixlore.dev>
In-Reply-To: <70352.rc336807851@nixpkgs.nixlore.dev>
References: <70352@nixpkgs.nixlore.dev> <70352.rc336807851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70352#discussion_r336879957
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gnupg/minimal.nix b/pkgs/tools/security/gnupg/minimal.nix
> @@ -0,0 +1,38 @@
> [...]
> +    version = p.version;
> +
> +    src = p.src;
> +
> +    nativeBuildInputs = p.nativeBuildInputs;
> +    buildInputs = p.buildInputs;
> +
> +    configureFlags = p.configureFlags ++ [ "--disable-sqlite" ];

Will do
