From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Py junos eznc
Date: Fri, 02 Mar 2018 20:01:25 +0000
Message-ID: <36215.rc171949243@nixpkgs.nixlore.dev>
In-Reply-To: <36215.patch.1689c3c53f69@nixpkgs.nixlore.dev>
References: <36215@nixpkgs.nixlore.dev> <36215.patch.1689c3c53f69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36215#discussion_r171949243
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scp/default.nix b/pkgs/development/python-modules/scp/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    paramiko
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/jbardin/scp.py;
> +    description = "scp module for paramiko";

Capitalize first letter (or even SCP in this case): https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes
