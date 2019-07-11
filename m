From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soundtouch: 2.0.0 -> 2.1.2
Date: Thu, 11 Jul 2019 20:41:29 +0000
Message-ID: <64409.rc302733175@nixpkgs.nixlore.dev>
In-Reply-To: <64409.rc302573678@nixpkgs.nixlore.dev>
References: <64409@nixpkgs.nixlore.dev> <64409.rc302573678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64409#discussion_r302733175
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/soundtouch/default.nix b/pkgs/development/libraries/soundtouch/default.nix
> @@ -1,22 +1,24 @@
> [...]
> +  src = fetchFromGitLab {
> +    owner = pname;
> +    repo = pname;
> +    rev = version;
> +    sha256 = "174wgm3s0inmbnkrlnspxjwm2014qhjhkbdqa5r8rbfi0nzqxzsz";
>    };
>  
>    buildInputs = [ autoconf automake libtool ];

Thank you! Rebased.
