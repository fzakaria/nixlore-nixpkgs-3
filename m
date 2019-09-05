From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macse: init at 2.03
Date: Thu, 05 Sep 2019 16:18:02 +0000
Message-ID: <63117.rc321358420@nixpkgs.nixlore.dev>
In-Reply-To: <63117.patch.e4108becbe72@nixpkgs.nixlore.dev>
References: <63117@nixpkgs.nixlore.dev> <63117.patch.e4108becbe72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63117#discussion_r321358420
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/macse/default.nix b/pkgs/applications/science/biology/macse/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    mkdir -p $out/share/java
> +    ln -s $src $out/share/java/macse.jar
> +    makeWrapper ${jre}/bin/java $out/bin/macse --add-flags "-jar $out/share/java/macse.jar"
> +  '';
> +
> +  meta = {
> +    description = "Multiple Alignment of Coding SEquences";
> +    homepage = https://bioweb.supagro.inra.fr/macse/;

Please quote.
