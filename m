From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Fix 8 python packages in python-unstable
Date: Wed, 17 Jul 2019 01:25:03 +0000
Message-ID: <64952.rc304186966@nixpkgs.nixlore.dev>
In-Reply-To: <64952.patch.b923a708677b@nixpkgs.nixlore.dev>
References: <64952@nixpkgs.nixlore.dev> <64952.patch.b923a708677b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64952#discussion_r304186966
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/glob2/default.nix b/pkgs/development/python-modules/glob2/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  checkPhase = ''
> +    ${python.interpreter} test.py
> +  '';
> +
> +  meta = with lib; {
> +    description = "Version of the glob module that can capture patterns and supports recursive wildcards";
> +    homepage = http://github.com/miracle2k/python-glob2/;

```suggestion
    homepage = https://github.com/miracle2k/python-glob2/;
```

https
