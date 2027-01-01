From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gam: 7.43.04 -> 7.57.03
Date: Fri, 01 Jan 2027 14:25:08 +0000
Message-ID: <606632.rc5117043452@nixpkgs.nixlore.dev>
In-Reply-To: <606632.patch.521ac7c18d60@nixpkgs.nixlore.dev>
References: <606632@nixpkgs.nixlore.dev> <606632.patch.521ac7c18d60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606632#discussion_r5117043452
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gam/modern-httplib2.nix b/pkgs/by-name/ga/gam/modern-httplib2.nix
> @@ -0,0 +1,65 @@
> [...]
> +  ]
> +  ++ finalAttrs.passthru.optional-dependencies.socks;
> +
> +  __darwinAllowLocalNetworking = true;
> +
> +  pythonImportsCheck = [ "modern_httplib2" ];
> +
> +  meta = {

Please add `meta.changelog`.
