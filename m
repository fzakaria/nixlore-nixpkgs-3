From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RDY] pygccxml + castxml + pybindgen
Date: Tue, 17 Oct 2017 11:43:08 +0000
Message-ID: <30473.rc145104137@nixpkgs.nixlore.dev>
In-Reply-To: <30473.rc145078796@nixpkgs.nixlore.dev>
References: <30473@nixpkgs.nixlore.dev> <30473.rc145078796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30473#discussion_r145104137
X-GitHub-Login: teto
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

Didn't know spdxId was an official register so I took a random one. Apache 2 license is registered though https://spdx.org/licenses/Apache-2.0.html. I will fix it
