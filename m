From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keras: 1.0.3 -> 1.1.1
Date: Tue, 29 Nov 2016 21:55:36 +0000
Message-ID: <20798.rc90123336@nixpkgs.nixlore.dev>
In-Reply-To: <20798.patch.b565cc2afa12@nixpkgs.nixlore.dev>
References: <20798@nixpkgs.nixlore.dev> <20798.patch.b565cc2afa12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20798#discussion_r90123336
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -30317,22 +30317,24 @@ in {
> [...]
>      propagatedBuildInputs = with self; [
> -      six Theano pyyaml
> +      six theano pyyaml
>      ];
>  
>      meta = {
> -      description = "Deep Learning library for Theano and TensorFlow";
> +      description = "Keras is a high-level neural networks library for Theano and TensorFlow";

Please remove the package name from the `description`, per the guidelines.
