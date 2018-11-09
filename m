From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nodePackages: 8_x -> 10_x
Date: Fri, 09 Nov 2018 08:54:30 +0000
Message-ID: <50003.rc232178916@nixpkgs.nixlore.dev>
In-Reply-To: <50003.patch.fba452f55696@nixpkgs.nixlore.dev>
References: <50003@nixpkgs.nixlore.dev> <50003.patch.fba452f55696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50003#discussion_r232178916
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/node-packages-v10.json b/pkgs/development/node-packages/node-packages-v10.json
> @@ -1,9 +1,142 @@
> [...]
> +, "jsonlint"
> +, "jsontool"
> +, "json-diff"
> +, "json-refs"
> +, "json-server"
> +, "js-yaml"
> +, "karma"
> +, { "kibana-authentication-proxy": "git://github.com/fangli/kibana-authentication-proxy.git" }

This one did not receive an update in 5 years. I think we can actually drop it.
