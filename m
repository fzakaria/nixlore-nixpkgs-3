From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mago: 1.66.3 -> 1.74.1
Date: Fri, 01 Jan 2027 12:00:01 +0000
Message-ID: <610103.rc5116418187@nixpkgs.nixlore.dev>
In-Reply-To: <610103.patch.0b566cd5d6bb@nixpkgs.nixlore.dev>
References: <610103@nixpkgs.nixlore.dev> <610103.patch.0b566cd5d6bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610103#discussion_r5116418187
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101120001.-1t250IAcYgt7-6oVLw-VWpJNFNAFuo6XTQ-Ujr7SPw@z>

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

```suggestion
    aws-lc
    rust-jemalloc-sys
```

For darwin, see https://github.com/NixOS/nixpkgs/pull/610103#issuecomment-8280235687.
