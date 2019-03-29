From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.joblib: 0.12.4 -> 0.13.2
Date: Fri, 29 Mar 2019 11:40:21 +0000
Message-ID: <57176.rc270374600@nixpkgs.nixlore.dev>
In-Reply-To: <57176.rc267278679@nixpkgs.nixlore.dev>
References: <57176@nixpkgs.nixlore.dev> <57176.rc267278679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57176#discussion_r270374600
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/joblib/default.nix b/pkgs/development/python-modules/joblib/default.nix
> @@ -10,21 +11,31 @@
> [...]
> +      sha256 = "0b381d1jzbn6ymj9r859ijk4yk9sd00giv51nqwzbbcmpv17kdas";
> +    })
> +  ];
> +
>    checkInputs = [ sphinx numpydoc pytest ];
>    propagatedBuildInputs = [ python-lz4 ];
>  
> +  # test_disk_used is broken

It fails on some on my system in the sanbox, on others it does not.
