From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add csfml package
Date: Sat, 23 Dec 2017 07:37:36 +0000
Message-ID: <33000.rc158578314@nixpkgs.nixlore.dev>
In-Reply-To: <33000.patch.0a0921786350@nixpkgs.nixlore.dev>
References: <33000@nixpkgs.nixlore.dev> <33000.patch.0a0921786350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33000#discussion_r158578314
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/csfml/default.nix b/pkgs/development/libraries/csfml/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    description = "Simple and fast multimedia library";
> +    longDescription = ''
> +      SFML is a simple, fast, cross-platform and object-oriented multimedia API.
> +      It provides access to windowing, graphics, audio and network.
> +      It is written in C++, and has bindings for various languages such as C, .Net, Ruby, Python.
> +    '';
> +    license = licenses.zlib;
> +    maintainers = [ maintainers.astsmtl ];

Is this you, @jpdoyle?
