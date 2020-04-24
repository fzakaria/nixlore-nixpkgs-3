From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu: init at 482
Date: Fri, 24 Apr 2020 01:36:05 +0000
Message-ID: <84117.rc414231713@nixpkgs.nixlore.dev>
In-Reply-To: <84117.rc414230113@nixpkgs.nixlore.dev>
References: <84117@nixpkgs.nixlore.dev> <84117.rc414230113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84117#discussion_r414231713
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/yuzu-mainline/default.nix b/pkgs/misc/emulators/yuzu-mainline/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    repo = "${pname}";
> +    fetchSubmodules = true;
> +    rev = "20c42dc9ea8bdc208d9d274350af2ff347876c76";
> +    sha256 = "0s9p5di9kcr8sh6iipv21b74c4dhn37an4khy4y7b9s9y8p1haim";
> +  };
> +
> +  nativeBuildInputs = [ cmake libressl ];
> +  buildInputs = [ SDL2 qtbase python2 alsaLib ]

```
ERROR: Cannot use '/nix/store/lm0w36273v76nnph1518gwbv1g45sl8w-python3-3.7.7/bin/python', Python 2.4 or later is required.
       Note that Python 3 or later is not yet supported.
       Use --python=/path/to/python to specify a supported Python.
```
