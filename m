From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gotop: 1.7.1 -> 2.0.1
Date: Tue, 19 Feb 2019 15:52:31 +0000
Message-ID: <56049.rc258102715@nixpkgs.nixlore.dev>
In-Reply-To: <56049.patch.9e8c2671d713@nixpkgs.nixlore.dev>
References: <56049@nixpkgs.nixlore.dev> <56049.patch.9e8c2671d713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56049#discussion_r258102715
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/gotop/default.nix b/pkgs/tools/system/gotop/default.nix
> @@ -2,15 +2,15 @@
> [...]
>      repo = "gotop";
>      owner = "cjbassi";
>      rev = version;
> -    sha256 = "0dxnhal10kv6ypsg6mildzpz6vi1iw996q47f4rv8hvfyrffhzc9";
> +    sha256 = "0xpm8nrn53kz65f93czflgdgr2a33qfi1w0gsgngrmaliq1vlpji";
>    };
>  
>    goDeps = ./deps.nix;

It looks like the deps are vendored in the github release tarball, can we drop deps.nix while we're at it and git rid of this line? :)
