From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mnist: init at 2018-11-16
Date: Tue, 27 Nov 2018 13:56:54 +0000
Message-ID: <50448.rc236672561@nixpkgs.nixlore.dev>
In-Reply-To: <50448.patch.9572ebe3b8a6@nixpkgs.nixlore.dev>
References: <50448@nixpkgs.nixlore.dev> <50448.patch.9572ebe3b8a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50448#discussion_r236672561
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3752,6 +3752,8 @@ with pkgs;
>  
>    mmv = callPackage ../tools/misc/mmv { };
>  
> +  mnist = callPackage ../data/machine-learning/mnist { };

There is a `### DATA` section further down the file.
