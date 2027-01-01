From: "patka-123" <patka-123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mago: 1.66.3 -> 1.74.1
Date: Fri, 01 Jan 2027 12:01:38 +0000
Message-ID: <610103.rc5116424141@nixpkgs.nixlore.dev>
In-Reply-To: <610103.rc5116418187@nixpkgs.nixlore.dev>
References: <610103@nixpkgs.nixlore.dev> <610103.rc5116418187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610103#discussion_r5116424141
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101120138.kdy4sqqvpoz-Xss48PCFGsjs2nN1qVO5NPVyG6tvL3M@z>

> diff --git a/pkgs/by-name/ma/mago/package.nix b/pkgs/by-name/ma/mago/package.nix
> @@ -3,41 +3,36 @@
> [...]
>    nativeBuildInputs = [
>      installShellFiles
>      pkg-config
>    ];
>  
>    buildInputs = [
> -    openssl
> +    aws-lc

See https://github.com/NixOS/nixpkgs/pull/610103/commits/0b566cd5d6bb53b012fad870fa0d629c55ae4738. I've only added it for Darwin.
