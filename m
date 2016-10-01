From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] fava: init at 1.0
Date: Sat, 01 Oct 2016 13:20:32 +0000
Message-ID: <15785.rc81450070@nixpkgs.nixlore.dev>
In-Reply-To: <15785.patch.fb1114d55150@nixpkgs.nixlore.dev>
References: <15785@nixpkgs.nixlore.dev> <15785.patch.fb1114d55150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15785#discussion_r81450070
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/fava/default.nix b/pkgs/applications/office/fava/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +    url = "https://github.com/aumayr/fava/archive/v${version}.tar.gz";
> +    sha256 = "0jj4prv9f8h4zzynw006gvlg5m7ccwhrgrgdlklncpvb1rkarzjc";
> +  };
> +
> +  propagatedBuildInputs = with python3Packages;
> +    [ flask dateutil pygments livereload wheel markdown2 flaskbabel tornado
> +      click
> +      beancount-pygments-lexer ] ++

unnecessary newline and ++
