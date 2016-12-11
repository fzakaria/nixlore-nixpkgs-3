From: "rlupton20" <rlupton20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] helm (kubernetes): init at v2.0.2
Date: Sun, 11 Dec 2016 15:55:56 +0000
Message-ID: <21075.rc91858515@nixpkgs.nixlore.dev>
In-Reply-To: <21075.rc91858484@nixpkgs.nixlore.dev>
References: <21075@nixpkgs.nixlore.dev> <21075.rc91858484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21075#discussion_r91858515
X-GitHub-Login: rlupton20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm/default.nix b/pkgs/applications/networking/cluster/helm/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    chmod +x $out/bin/${pname}
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/kubernetes/helm;
> +    description = "A package manager for kubernetes";
> +    license = licenses.asl20;
> +    platforms = platforms.linux ++ platforms.darwin;

Sure. There is a list of maintainers somewhere - presumably I need to add myself to that?
