From: "1pakch" <1pakch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python-i3ipc: init at 1.3.0
Date: Mon, 27 Nov 2017 09:40:39 +0000
Message-ID: <32030.rc153145570@nixpkgs.nixlore.dev>
In-Reply-To: <32030.rc153049086@nixpkgs.nixlore.dev>
References: <32030@nixpkgs.nixlore.dev> <32030.rc153049086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32030#discussion_r153145570
X-GitHub-Login: 1pakch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/i3ipc/default.nix b/pkgs/development/python-modules/i3ipc/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    owner = "acrisci";
> +    repo = "i3ipc-python";
> +    rev = "refs/tags/v${version}";
> +    inherit sha256;
> +    fetchSubmodules = true; # because a tag is used
> +  };
> +
> +  doCheck = false;

Added a comment
