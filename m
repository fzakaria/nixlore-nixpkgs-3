From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tartube: init at 2.0.016
Date: Fri, 24 Apr 2020 19:53:14 +0000
Message-ID: <85948.rc414825269@nixpkgs.nixlore.dev>
In-Reply-To: <85948.patch.3acee227915c@nixpkgs.nixlore.dev>
References: <85948@nixpkgs.nixlore.dev> <85948.patch.3acee227915c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85948#discussion_r414825269
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/tartube/default.nix b/pkgs/applications/video/tartube/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "axcore";
> +    repo = "tartube";
> +    rev = "v${version}";
> +    sha256 = "1y77ykihyi4v6xlsm5xldbs9lzq229l574rxz6qfvrjcbbwajfj9";
> +  };
> +
> +  patches = [];

```suggestion
```
