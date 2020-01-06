From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-packr: init at 1.13.7
Date: Mon, 06 Jan 2020 05:00:05 +0000
Message-ID: <60069.rc363158755@nixpkgs.nixlore.dev>
In-Reply-To: <60069.patch.456d28e6e755@nixpkgs.nixlore.dev>
References: <60069@nixpkgs.nixlore.dev> <60069.patch.456d28e6e755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60069#discussion_r363158755
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/go-packr/default.nix b/pkgs/development/tools/go-packr/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  src = fetchgit {
> +    inherit rev;
> +    url = "https://github.com/gobuffalo/packr";
> +    sha256 = "0hs62w1bv96zzfqqmnq18w71v0kmh4qrqpkf2y8qngvwgan761gd";
> +  };
> +
> +  meta = with stdenv.lib; {
> +    license = licenses.mit;

Please add `meta.description` and `meta.homepage`.
