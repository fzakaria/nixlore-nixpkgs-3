From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pybitmessage: 0.4.4 -> 0.6.2
Date: Mon, 17 Jul 2017 14:08:54 +0000
Message-ID: <26616.rc127717711@nixpkgs.nixlore.dev>
In-Reply-To: <26616.rc124123508@nixpkgs.nixlore.dev>
References: <26616@nixpkgs.nixlore.dev> <26616.rc124123508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26616#discussion_r127717711
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/wrap.sh b/pkgs/development/interpreters/python/wrap.sh
> @@ -30,7 +30,7 @@ patchPythonScript() {
>  
>      # The magicalSedExpression will invoke a "$(basename "$f")", so
>      # if you change $f to something else, be sure to also change it
> -    # in pkgs/top-level/python-packages.nix!
> +    # in wrap-python.nix!
>      # It also uses $program_PYTHONPATH.
>      sed -i "$f" -re '@magicalSedExpression@'
>  }

just ignore this comment.
