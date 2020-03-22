From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jemalloc450: enable to default option disable-initial-exec-tls
Date: Sun, 22 Mar 2020 09:24:15 +0000
Message-ID: <82711.rc396071642@nixpkgs.nixlore.dev>
In-Reply-To: <82711.patch.287a8e28e62a@nixpkgs.nixlore.dev>
References: <82711@nixpkgs.nixlore.dev> <82711.patch.287a8e28e62a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82711#discussion_r396071642
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12222,6 +12222,7 @@ in
>    jemalloc = callPackage ../development/libraries/jemalloc { };
>  
>    jemalloc450 = callPackage ../development/libraries/jemalloc/jemalloc450.nix { };

Can you also remove this one: 

```suggestion
```

We are not using it anywhere except in mariadb.
