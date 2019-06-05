From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shelldap: init at 1.4.0
Date: Wed, 05 Jun 2019 23:56:13 +0000
Message-ID: <56933.rc290978916@nixpkgs.nixlore.dev>
In-Reply-To: <56933.rc288088644@nixpkgs.nixlore.dev>
References: <56933@nixpkgs.nixlore.dev> <56933.rc288088644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56933#discussion_r290978916
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/shelldap/default.nix b/pkgs/tools/misc/shelldap/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    mkdir -p $out/bin
> +    cp shelldap $out/bin
> +  '';
> +  outputs = [ "out" ];
> +  meta = with stdenv.lib; {
> +    homepage = https://bitbucket.org/mahlon/shelldap/;
> +    description = "A handy shell-like interface for browsing LDAP servers and editing their content";
> +    license = with stdenv.lib.licenses; [ bsd3 ];

Indeed thanks.
