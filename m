From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add licenses
Date: Wed, 17 Oct 2018 20:59:12 +0000
Message-ID: <48638.rc226092242@nixpkgs.nixlore.dev>
In-Reply-To: <48638.patch.1d902ca5a2e3@nixpkgs.nixlore.dev>
References: <48638@nixpkgs.nixlore.dev> <48638.patch.1d902ca5a2e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48638#discussion_r226092242
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libite/default.nix b/pkgs/development/libraries/libite/default.nix
> @@ -31,6 +31,7 @@ stdenv.mkDerivation rec {
>      '';
>      platforms = platforms.unix;
>      maintainers = with maintainers; [ fpletz ];
> +    license = with licenses; [ mit isc ];

```suggestion
    license = with licenses; [ mit isc bsd2 bsd3 ];
```

`pidfile.c` states BSD-2
`queue.h` states BSD-3
