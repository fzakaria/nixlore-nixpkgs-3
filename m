From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] nixos-option C++ rewrite with --all
Date: Mon, 16 Sep 2019 17:37:42 +0000
Message-ID: <68193.rc324799154@nixpkgs.nixlore.dev>
In-Reply-To: <68193.rc322347310@nixpkgs.nixlore.dev>
References: <68193@nixpkgs.nixlore.dev> <68193.rc322347310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68193#discussion_r324799154
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-option/nixos-option.cc b/nixos/modules/installer/tools/nixos-option/nixos-option.cc
> @@ -0,0 +1,599 @@
> [...]
> +
> +    out << "\n\nDefault:\n";
> +    printAttr(ctx, out, "default", option);
> +
> +    out << "\n\nType:\n";
> +    printAttr(ctx, out, "type.description", option);
> +
> +    out << "\n\nExample:\n";

Done
