From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] envelope: init at 0.0.4
Date: Fri, 11 Oct 2019 22:11:18 +0000
Message-ID: <70763.rc334190677@nixpkgs.nixlore.dev>
In-Reply-To: <70763.patch.5075996b5921@nixpkgs.nixlore.dev>
References: <70763@nixpkgs.nixlore.dev> <70763.patch.5075996b5921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70763#discussion_r334190677
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/envelope/default.nix b/pkgs/applications/office/envelope/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "cjfloss";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "111lq1gijcm7qwpac09q11ymwiw2x3m12a28ki52f28fb1amvffc";
> +  };
> +
> +  nativeBuildInputs = [

please add `gettext`
