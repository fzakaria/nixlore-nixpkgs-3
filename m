From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gdub: init at 0.2.0
Date: Sun, 10 Jan 2021 19:33:53 +0000
Message-ID: <82989.rc554612222@nixpkgs.nixlore.dev>
In-Reply-To: <82989.patch.ca3db4d76c5d@nixpkgs.nixlore.dev>
References: <82989@nixpkgs.nixlore.dev> <82989.patch.ca3db4d76c5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82989#discussion_r554612222
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gdub/default.nix b/pkgs/development/tools/build-managers/gdub/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "0ddb5y5n02ajj7n07i8a6v833w67ls9adasvl9zwn73s98fg2w8j";
> +  };
> +
> +  preferLocalBuild = true;
> +  dontBuild = true;
> +
> +  phases = "installPhase";

```suggestion
```
