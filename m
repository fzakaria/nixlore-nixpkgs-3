From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wmutils-opt: init at v1.0
Date: Mon, 30 Jan 2017 20:31:40 +0000
Message-ID: <22281.rc98533832@nixpkgs.nixlore.dev>
In-Reply-To: <22281.rc98533640@nixpkgs.nixlore.dev>
References: <22281@nixpkgs.nixlore.dev> <22281.rc98533640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22281#discussion_r98533832
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/wmutils-opt/default.nix b/pkgs/tools/X11/wmutils-opt/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  installFlags = [ "PREFIX=$(out)" ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Optional addons to wmutils";
> +    homepage = https://github.com/wmutils/opt;
> +    license = licenses.isc;
> +    maintainers = with stdenv.lib.maintainers; [ vifino ];

Okay.
