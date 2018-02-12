From: "npavlinek" <npavlinek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yokadi: init at 1.1.1
Date: Mon, 12 Feb 2018 18:48:37 +0000
Message-ID: <34900.rc167650123@nixpkgs.nixlore.dev>
In-Reply-To: <34900.rc167634973@nixpkgs.nixlore.dev>
References: <34900@nixpkgs.nixlore.dev> <34900.rc167634973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34900#discussion_r167650123
X-GitHub-Login: npavlinek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/yokadi/default.nix b/pkgs/applications/misc/yokadi/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    pycrypto
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    description = "A command line oriented, sqlite powered, todo-list";
> +    homepage = https://yokadi.github.io/index.html;
> +    license = licenses.gpl3;
> +    maintainers = maintainers.nipav;

Ok, thank you. I'll fix everything else and push.
