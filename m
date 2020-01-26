From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kotatogram-desktop: init at 1.1.5
Date: Sun, 26 Jan 2020 18:07:16 +0000
Message-ID: <75210.rc371018691@nixpkgs.nixlore.dev>
In-Reply-To: <75210.patch.6afcb2a7a8eb@nixpkgs.nixlore.dev>
References: <75210@nixpkgs.nixlore.dev> <75210.patch.6afcb2a7a8eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75210#discussion_r371018691
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libtgvoip/default.nix b/pkgs/development/libraries/libtgvoip/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    repo = "libtgvoip";
> +    rev = "ade4434f1c6efabecc3b548ca1f692f8d103d22a";
> +    sha256 = "1bhnx3sknadx7a4qk9flh356kffb02xx32grj7cj7ik4rarccgp0";
> +  };
> +
> +  outputs = [ "out" "dev" ];
> +
> +  nativeBuildInputs = [ pkgconfig autoreconfHook ];

```suggestion
  nativeBuildInputs = [ pkg-config autoreconfHook ];
```
