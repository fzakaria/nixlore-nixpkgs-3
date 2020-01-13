From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gobetween: init at 0.7.0
Date: Mon, 13 Jan 2020 13:15:27 +0000
Message-ID: <77597.rc365796905@nixpkgs.nixlore.dev>
In-Reply-To: <77597.rc365685153@nixpkgs.nixlore.dev>
References: <77597@nixpkgs.nixlore.dev> <77597.rc365685153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77597#discussion_r365796905
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/gobetween/default.nix b/pkgs/servers/gobetween/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "yyyar";
> +    repo = "gobetween";
> +    rev = "7d8a7368a535641df273c6b962750c1113d0c6b0";
> +    sha256 = "628e9a3f37aa12f3c54ef7b81a707ea732179a0aa7bb621b8cd833535f27546e";
> +  };
> +  modSha256 =

added space. long line is split by [nixfmt](https://github.com/serokell/nixfmt), it does look odd, but i'm trying to apply nixfmt as much as possible. I can change if it's a problem.
