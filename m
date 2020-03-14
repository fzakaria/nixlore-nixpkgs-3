From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.ffmpeg-normalize: init at 1.15.7
Date: Sat, 14 Mar 2020 23:23:45 +0000
Message-ID: <82595.rc392627275@nixpkgs.nixlore.dev>
In-Reply-To: <82595.r374760373@nixpkgs.nixlore.dev>
References: <82595@nixpkgs.nixlore.dev> <82595.r374760373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82595#discussion_r392627275
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ffmpeg-normalize/default.nix b/pkgs/development/python-modules/ffmpeg-normalize/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  version = "1.15.7";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0161939f864e973b11d50170c657baf3e1433147f46c74a74ed5025a822e9a2d";
> +  };
> +
> +  propagatedBuildInputs = [ ffmpeg tqdm ];

```suggestion

  propagatedBuildInputs = [ ffmpeg tqdm ];
```
