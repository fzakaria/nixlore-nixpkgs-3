From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] infix: init at 1.2
Date: Sat, 15 Jun 2019 18:08:32 +0000
Message-ID: <63010.rc294055255@nixpkgs.nixlore.dev>
In-Reply-To: <63010.patch.db8029726242@nixpkgs.nixlore.dev>
References: <63010@nixpkgs.nixlore.dev> <63010.patch.db8029726242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63010#discussion_r294055255
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/infix/default.nix b/pkgs/development/python-modules/infix/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  version = "1.2";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "a1bfdcf875bc072f41e426d0673f2e3017750743bb90cc725fffb292eb09648c";
> +  };
> +
> +  doCheck = true;

not needed
