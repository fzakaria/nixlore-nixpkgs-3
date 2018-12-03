From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mnist: init at 2018-11-16
Date: Mon, 03 Dec 2018 03:21:19 +0000
Message-ID: <50448.rc238135906@nixpkgs.nixlore.dev>
In-Reply-To: <50448.rc237015173@nixpkgs.nixlore.dev>
References: <50448@nixpkgs.nixlore.dev> <50448.rc237015173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50448#discussion_r238135906
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/machine-learning/mnist/default.nix b/pkgs/data/machine-learning/mnist/default.nix
> @@ -0,0 +1,45 @@
> +{ stdenvNoCC, fetchurl }:
> +let
> +  srcs = {
> +    train-images = fetchurl {
> +      url = "http://yann.lecun.com/exdb/mnist/train-images-idx3-ubyte.gz";
> +      sha256 = "029na81z5a1c9l1a8472dgshami6f2iixs3m2ji6ym6cffzwl3s4";
> +    };
> +    train-labels= fetchurl {

Done
