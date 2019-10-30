From: "dywedir" <dywedir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wofi: init at 2019-10-28
Date: Wed, 30 Oct 2019 21:16:07 +0000
Message-ID: <72298.rc340862045@nixpkgs.nixlore.dev>
In-Reply-To: <72298.patch.9b66a895c232@nixpkgs.nixlore.dev>
References: <72298@nixpkgs.nixlore.dev> <72298.patch.9b66a895c232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72298#discussion_r340862045
X-GitHub-Login: dywedir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/wofi/default.nix b/pkgs/applications/misc/wofi/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  src = fetchhg {
> +    url = "https://hg.sr.ht/~scoopta/wofi";
> +    rev = "3fac708b2b541bb9927ec1b2389c4eb294e1b35b";
> +    sha256 = "0sp9hqm1lv9wyxj8z7vazs25nvl6yznd5vfhmwb51axwkr79s2ym";
> +  };
> +
> +  nativeBuildInputs = [ pkgconfig ];

```suggestion
  nativeBuildInputs = [ pkg-config ];
```
