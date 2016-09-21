From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xsel: 1.2.0 -> git-2016-09-02
Date: Wed, 21 Sep 2016 18:03:19 +0000
Message-ID: <18774.rc79895635@nixpkgs.nixlore.dev>
In-Reply-To: <18774.rc79698498@nixpkgs.nixlore.dev>
References: <18774@nixpkgs.nixlore.dev> <18774.rc79698498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18774#discussion_r79895635
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/xsel/default.nix b/pkgs/tools/misc/xsel/default.nix
> @@ -1,13 +1,22 @@
> [...]
> +    owner = "kfish";
> +    repo = "xsel";
> +    rev = "aa7f57eed805adb09e9c59c8ea841870e8206b81";
> +    sha256 = "04mrc8j0rr7iy1k6brfxnx26pmxm800gh4nqrxn6j2lz6vd5y9m5";
>    };
>  
> -  buildInputs = [xlibsWrapper];
> +  buildInputs = [ xlibsWrapper autoreconfHook ];

Will do.
