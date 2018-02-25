From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.jupyterhub-ldapauthenticator: init at 1.1
Date: Sun, 25 Feb 2018 09:27:18 +0000
Message-ID: <35467.rc170447010@nixpkgs.nixlore.dev>
In-Reply-To: <35467.patch.23b6f5e22962@nixpkgs.nixlore.dev>
References: <35467@nixpkgs.nixlore.dev> <35467.patch.23b6f5e22962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35467#discussion_r170447010
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jupyterhub-ldapauthenticator/default.nix b/pkgs/development/python-modules/jupyterhub-ldapauthenticator/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  # No tests implemented
> +  doCheck = false;
> +   
> +  propagatedBuildInputs = [ jupyterhub ldap3 ];
> +
> +  meta = with lib; {
> +    description = "Simple LDAP Authenticator Plugin for JupyterHub.";

No `.`
