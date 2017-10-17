From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RDY] pygccxml + castxml + pybindgen
Date: Tue, 17 Oct 2017 09:42:49 +0000
Message-ID: <30473.rc145078796@nixpkgs.nixlore.dev>
In-Reply-To: <30473.r69822991@nixpkgs.nixlore.dev>
References: <30473@nixpkgs.nixlore.dev> <30473.r69822991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30473#discussion_r145078796
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -39,6 +39,11 @@ lib.mapAttrs (n: v: v // { shortName = n; }) rec {
>      url = http://developer.amd.com/amd-license-agreement/;
>    };
>  
> +  apache2 = spdx {
> +    spdxId = "AL-2.0";

According to https://spdx.org/licenses/, that license does not exist.
