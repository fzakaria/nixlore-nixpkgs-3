From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbdime: init at 1.0.6
Date: Fri, 17 May 2019 02:22:23 +0000
Message-ID: <61606.rc284958695@nixpkgs.nixlore.dev>
In-Reply-To: <61606.r238713926@nixpkgs.nixlore.dev>
References: <61606@nixpkgs.nixlore.dev> <61606.r238713926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61606#discussion_r284958695
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jsonschema/default.nix b/pkgs/development/python-modules/jsonschema/default.nix
> @@ -1,26 +1,44 @@
> [...]
> +  propagatedBuildInputs = [
> +    attrs
> +    functools32
> +    pyrsistent
> +    six
> +    twisted
> +    perf
> +    tox

tox should go to checkInputs I think ?
