From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitmath: init at 1.3.1.2
Date: Tue, 20 Mar 2018 17:38:59 +0000
Message-ID: <37462.rc175860181@nixpkgs.nixlore.dev>
In-Reply-To: <37462.patch.0b919d47657a@nixpkgs.nixlore.dev>
References: <37462@nixpkgs.nixlore.dev> <37462.patch.0b919d47657a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37462#discussion_r175860181
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bitmath/default.nix b/pkgs/development/python-modules/bitmath/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  meta = with stdenv.lib; {
> +    description = ''
> +      module for representing and manipulating file sizes with different prefix
> +      notations (file size unit conversion)
> +    '';
> +    homepage = "https://github.com/tbielawa/bitmath";
> +    license = licenses.mit;
> +    platforms = platforms.all;

should be dropped
