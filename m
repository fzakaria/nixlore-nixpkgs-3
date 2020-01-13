From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gobetween: init at 0.7.0
Date: Mon, 13 Jan 2020 08:33:15 +0000
Message-ID: <77597.rc365685153@nixpkgs.nixlore.dev>
In-Reply-To: <77597.patch.08421c2cb5a4@nixpkgs.nixlore.dev>
References: <77597@nixpkgs.nixlore.dev> <77597.patch.08421c2cb5a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77597#discussion_r365685153
X-GitHub-Login: jonringer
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

should be one line, and please put a space between that and src
```suggestion

  modSha256 =
```
