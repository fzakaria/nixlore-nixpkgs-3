From: "seqizz" <seqizz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-toolbox: 0.9.4 -> 1.0.10
Date: Fri, 22 May 2020 09:16:43 +0000
Message-ID: <88509.rc429136059@nixpkgs.nixlore.dev>
In-Reply-To: <88509.rc428990095@nixpkgs.nixlore.dev>
References: <88509@nixpkgs.nixlore.dev> <88509.rc428990095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88509#discussion_r429136059
X-GitHub-Login: seqizz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-toolbox/default.nix b/pkgs/development/python-modules/python-toolbox/default.nix
> @@ -4,23 +4,25 @@
> [...]
>      rev = version;
> -    sha256 = "1qy2sfqfrkgxixmd22v5lkrdykdfiymsd2s3xa7ndlvg084cgj6r";
> +    sha256 = "1hpls1hwisdjx1g15cq052bdn9fvh43r120llws8bvgvj9ivnaha";
>    };
>  
>    checkInputs = [
>      docutils
>      nose

Yep, removed. Thx.
(I wonder if we can determine such things automatically via checking reads of the dependencies etc.)
