From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.stack-data: init at 0.0.7
Date: Thu, 19 Nov 2020 18:09:32 +0000
Message-ID: <88494.rc527095033@nixpkgs.nixlore.dev>
In-Reply-To: <88494.rc527080185@nixpkgs.nixlore.dev>
References: <88494@nixpkgs.nixlore.dev> <88494.rc527080185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88494#discussion_r527095033
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stack-data/default.nix b/pkgs/development/python-modules/stack-data/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    executing
> +    pure-eval
> +  ];
> +
> +  checkInputs = [
> +    littleutils
> +    pygments
> +    pytest

Oh, now I learned something new! :+1: Yes, fixed now.
