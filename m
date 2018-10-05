From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubeval: init at 0.7.3
Date: Fri, 05 Oct 2018 06:31:55 +0000
Message-ID: <47692.rc222903800@nixpkgs.nixlore.dev>
In-Reply-To: <47692.rc222802192@nixpkgs.nixlore.dev>
References: <47692@nixpkgs.nixlore.dev> <47692.rc222802192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47692#discussion_r222903800
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kubeval/default.nix b/pkgs/applications/networking/cluster/kubeval/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +      repo = "kubernetes-json-schema";
> +      rev = "c7672fd48e1421f0060dd54b6620baa2ab7224ba";
> +      sha256 = "0picr3wvjx4qv158jy4f60pl225rm4mh0l97pf8nqi9h9x4x888p";
> +    };
> +
> +    installPhase = ''
> +      mkdir -p $out/kubernetes-json-schema/master
> +      cp -R . $out/kubernetes-json-schema/master

Ok. Thanks for your explanation!
