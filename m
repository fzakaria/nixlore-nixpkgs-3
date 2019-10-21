From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clfft: init at 2.12.2
Date: Mon, 21 Oct 2019 06:28:18 +0000
Message-ID: <71494.rc336853125@nixpkgs.nixlore.dev>
In-Reply-To: <71494@nixpkgs.nixlore.dev>
References: <71494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71494#discussion_r336853125
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/clFFT/default.nix b/pkgs/development/libraries/clFFT/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    repo = "clFFT";
> +    rev = "ce107c4d5432d70321af8980a5e7fb64c4b4cce4";
> +    sha256 = "134vb6214hn00qy84m4djg4hqs6hw19gkp8d0wlq8gb9m3mfx7na";
> +  };
> +
> +  postPatch = ''
> +    cd src
> +  '';

```nix
  sourceRoot = "source/src";
```
