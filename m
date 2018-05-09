From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yrd: init at 0.5.3
Date: Wed, 09 May 2018 07:10:16 +0000
Message-ID: <40166.rc186948722@nixpkgs.nixlore.dev>
In-Reply-To: <40166.patch.82550c639ea8@nixpkgs.nixlore.dev>
References: <40166@nixpkgs.nixlore.dev> <40166.patch.82550c639ea8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40166#discussion_r186948722
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/yrd/default.nix b/pkgs/tools/networking/yrd/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    repo = "${pname}";
> +    rev = "v${version}";
> +    inherit sha256;
> +  };
> +
> +  propagatedBuildInputs = with pythonPackages; [ argh ];
> +
> +  meta = with stdenv.lib; {

The license is attribute is missing
