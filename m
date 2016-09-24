From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redprl: init at 2016-09-22
Date: Sat, 24 Sep 2016 01:04:41 +0000
Message-ID: <18866.rc80349202@nixpkgs.nixlore.dev>
In-Reply-To: <18866.rc80298595@nixpkgs.nixlore.dev>
References: <18866@nixpkgs.nixlore.dev> <18866.rc80298595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18866#discussion_r80349202
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/redprl/default.nix b/pkgs/applications/science/logic/redprl/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    source $stdenv/setup
> +    mkdir -p $out/bin
> +    cp -r $src/* .
> +    chmod -R +w src
> +    ./script/mlton.sh
> +    mv ./bin/redprl $out/bin
> +  '';
> +  meta = {

Okay, done.
