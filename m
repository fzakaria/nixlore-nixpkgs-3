From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mbed-cli: 1.9.1 -> 1.10.2
Date: Fri, 10 Jan 2020 20:56:36 +0000
Message-ID: <68947.rc365426944@nixpkgs.nixlore.dev>
In-Reply-To: <68947.patch.d1b9c0121098@nixpkgs.nixlore.dev>
References: <68947@nixpkgs.nixlore.dev> <68947.patch.d1b9c0121098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68947#discussion_r365426944
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/mbed-cli/default.nix b/pkgs/development/tools/mbed-cli/default.nix
> @@ -1,22 +1,40 @@
> [...]
> -    sha256 = "1228plh55id03qywsw0ai88ypdpbh9iz18jfcyhn21pci7mj77fv";
> +    sha256 = "150aldvj9msxdfdsn0mh2i706yiqp2h383ax9gmyn4nrfkf2yskz";
>    };
>  
> +  buildInputs = [
> +    git
> +    mercurial
> +  ];

looks like you patch these in, probably not needed at all
