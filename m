From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] modex: add modex analysis tool package
Date: Thu, 19 Oct 2017 07:42:40 +0000
Message-ID: <30571.rc145620480@nixpkgs.nixlore.dev>
In-Reply-To: <30571.patch.aadc9b3eed26@nixpkgs.nixlore.dev>
References: <30571@nixpkgs.nixlore.dev> <30571.patch.aadc9b3eed26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30571#discussion_r145620480
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/modex/default.nix b/pkgs/development/tools/analysis/modex/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    '';
> +  
> +  propagatedBuildInputs = [ ];
> +
> +  buildInputs = [ bison flex ];
> +
> +  meta = {
> +    description = "Mechanical extraction of verification models from implementation level C code for spin.";

The description should not end with a period.
