From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] httpstat: init at 1.2.0
Date: Sat, 08 Oct 2016 22:38:12 +0000
Message-ID: <19357.rc82510922@nixpkgs.nixlore.dev>
In-Reply-To: <19357.patch.26f75f7d3194@nixpkgs.nixlore.dev>
References: <19357@nixpkgs.nixlore.dev> <19357.patch.26f75f7d3194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19357#discussion_r82510922
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/httpstat/default.nix b/pkgs/tools/networking/httpstat/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +      ln -s $out/${python.sitePackages}/httpstat.py $out/bin/httpstat
> +      chmod +x $out/bin/httpstat
> +    '';
> +
> +    meta = {
> +      description = "curl statistics made simple";
> +      homepage = https://github.com/reorx/httpstat;
> +      license = stdenv.lib.licenses.mit;

do you want to maintain this?
