From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vispy: init at 0.6.4
Date: Mon, 17 Feb 2020 03:02:23 +0000
Message-ID: <79235.rc379968429@nixpkgs.nixlore.dev>
In-Reply-To: <79235.patch.5f57e9fcbe9e@nixpkgs.nixlore.dev>
References: <79235@nixpkgs.nixlore.dev> <79235.patch.5f57e9fcbe9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79235#discussion_r379968429
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vispy/default.nix b/pkgs/development/python-modules/vispy/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  propagatedBuildInputs = [
> +    numpy freetype-py fontconfig libGL
> +  ];
> +
> +  doCheck = false;  # otherwise runs OSX code on linux.
> +
> +  meta = with lib; {
> +    homepage = http://vispy.org/index.html;

```suggestion
    homepage = "http://vispy.org/index.html";
```
