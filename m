From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luckybackup: init at 0.5.0
Date: Mon, 30 Dec 2019 17:58:01 +0000
Message-ID: <76682.rc362054363@nixpkgs.nixlore.dev>
In-Reply-To: <76682.rc361888790@nixpkgs.nixlore.dev>
References: <76682@nixpkgs.nixlore.dev> <76682.rc361888790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76682#discussion_r362054363
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/luckybackup/default.nix b/pkgs/tools/backup/luckybackup/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  version = "0.5.0";
> +
> +  src = fetchurl {
> +    url = "mirror://sourceforge/project/luckybackup/${version}/source/${pname}-${version}.tar.gz";
> +    sha256 = "0nwjsk1j33pm8882jbj8h6nxn6n5ab9dxqpqkay65pfbhcjay0g8";
> +  };
> +
> +  buildInputs = with stdenv.lib;

Yeah. I will update my "templates"!
