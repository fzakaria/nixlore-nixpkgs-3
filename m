From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.icecream: init at 2.0.0
Date: Sun, 26 Apr 2020 01:53:03 +0000
Message-ID: <86029.rc415188521@nixpkgs.nixlore.dev>
In-Reply-To: <86029.patch.6d9528259626@nixpkgs.nixlore.dev>
References: <86029@nixpkgs.nixlore.dev> <86029.patch.6d9528259626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86029#discussion_r415188521
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/executing/default.nix b/pkgs/development/python-modules/executing/default.nix
> @@ -0,0 +1,18 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1f00yzljlyd4j3iajnhqvjm2n1vkkcwg4cinhvzj9fiyc0rafcm2";
> +  };
> +
> +  meta = with lib; {
> +    description = "Get information about what a frame is currently doing, particularly the AST node being executed";
> +    homepage = https://github.com/alexmojaki/executing;

rfc 45
```suggestion
    homepage = "https://github.com/alexmojaki/executing";
```
