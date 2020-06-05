From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boolector: 3.0.0 -> 3.2.1
Date: Fri, 05 Jun 2020 22:30:47 +0000
Message-ID: <88779.rc436192598@nixpkgs.nixlore.dev>
In-Reply-To: <88779.patch.e91a6d7ad702@nixpkgs.nixlore.dev>
References: <88779@nixpkgs.nixlore.dev> <88779.patch.e91a6d7ad702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88779#discussion_r436192598
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/btor2tools/default.nix b/pkgs/applications/science/logic/btor2tools/default.nix
> @@ -1,24 +1,24 @@
> [...]
> +  version = "1.0.0-pre_${src.rev}";
>  
>    src = fetchFromGitHub {
>      owner  = "boolector";
>      repo   = "btor2tools";
> -    rev    = "8c150b39cdbcdef4247344acf465d75ef642365d";
> -    sha256 = "1r5pid4x567nms02ajjrz3v0zj18k0fi5pansrmc2907rnx2acxx";
> +    rev    = "9831f99";

Please use the full hash rather than a short 7-8 character one (this isn't really a technical issue, but just one of keeping a consistent style.)
