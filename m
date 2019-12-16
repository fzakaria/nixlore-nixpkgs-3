From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xandikos: init at 0.1.0
Date: Mon, 16 Dec 2019 17:04:01 +0000
Message-ID: <75532.rc358352854@nixpkgs.nixlore.dev>
In-Reply-To: <75532.rc358125427@nixpkgs.nixlore.dev>
References: <75532@nixpkgs.nixlore.dev> <75532.rc358125427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75532#discussion_r358352854
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/xandikos/default.nix b/pkgs/servers/xandikos/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    jinja2
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Lightweight CalDAV/CardDAV server";
> +    homepage = "https://github.com/jelmer/xandikos";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ "0x4A6F" ];

Haven't thought about that.
