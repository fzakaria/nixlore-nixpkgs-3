From: "leenaars" <leenaars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.dockerfile-parse: init at 0.0.13
Date: Sat, 05 Jan 2019 10:44:36 +0000
Message-ID: <53422.rc245474092@nixpkgs.nixlore.dev>
In-Reply-To: <53422.rc245440385@nixpkgs.nixlore.dev>
References: <53422@nixpkgs.nixlore.dev> <53422.rc245440385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53422#discussion_r245474092
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dockerfile-parse/default.nix b/pkgs/development/python-modules/dockerfile-parse/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  pname = "dockerfile-parse";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1p0x81q3m3nlj4rqal9a959xcbjhncb548wd4wr3l7dpiajqqc9c";
> +  };
> +
> +  patchPhase = ''

Done.
