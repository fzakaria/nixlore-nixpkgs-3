From: "sergei-mironov" <sergei-mironov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mxnet: 1.1.0 -> 1.2.0
Date: Sat, 14 Jul 2018 12:43:24 +0000
Message-ID: <42807.rc202514157@nixpkgs.nixlore.dev>
In-Reply-To: <42807.rc201910244@nixpkgs.nixlore.dev>
References: <42807@nixpkgs.nixlore.dev> <42807.rc201910244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42807#discussion_r202514157
X-GitHub-Login: sergei-mironov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1860,14 +1862,18 @@ in {
>      inherit (pkgs.mxnet) name version src meta;
>  
>      buildInputs = [ pkgs.mxnet ];
> -    propagatedBuildInputs = with self; [ requests numpy graphviz ];
> +    propagatedBuildInputs = with self; [ requests numpy graphviz onnx ];

Done
