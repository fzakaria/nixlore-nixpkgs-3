From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [WIP] bazel, tensorflow: enable Darwin source build
Date: Sat, 24 Mar 2018 23:34:18 +0000
Message-ID: <37608.rc176923312@nixpkgs.nixlore.dev>
In-Reply-To: <37608.rc176354861@nixpkgs.nixlore.dev>
References: <37608@nixpkgs.nixlore.dev> <37608.rc176354861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37608#discussion_r176923312
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
> @@ -58,7 +61,8 @@ let
>      nativeBuildInputs = [ swig which ];
>  
>      buildInputs = [ python jemalloc openmpi glibcLocales numpy ]
> -      ++ lib.optionals cudaSupport [ cudatoolkit cudnn nvidia_x11 ];
> +      ++ lib.optionals cudaSupport [ cudatoolkit cudnn nvidia_x11 ]

👍
