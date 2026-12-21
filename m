From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stencila: init at 2.19.0
Date: Mon, 21 Dec 2026 17:16:36 +0000
Message-ID: <605578.rc5005100446@nixpkgs.nixlore.dev>
In-Reply-To: <605578.patch.7145e497817d@nixpkgs.nixlore.dev>
References: <605578@nixpkgs.nixlore.dev> <605578.patch.7145e497817d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605578#discussion_r5005100446
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221171636.m5aXMagogTT24JSQXoN5JuDMgGV3WxWP6DvDZ3e7gys@z>

> diff --git a/pkgs/by-name/st/stencila/package.nix b/pkgs/by-name/st/stencila/package.nix
> @@ -0,0 +1,140 @@
> [...]
> +
> +          stencila render demo.smd out.html --yes
> +          grep -q 'stencila-integer>42</stencila-integer>' out.html
> +          touch $out
> +        '';
> +  };
> +
> +  meta = {

https://github.com/stencila/stencila/blob/main/CHANGELOG.md
