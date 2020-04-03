From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quaternion: update, libquotient: init
Date: Fri, 03 Apr 2020 12:16:10 +0000
Message-ID: <84160.rc402962790@nixpkgs.nixlore.dev>
In-Reply-To: <84160.patch.3ceefd208642@nixpkgs.nixlore.dev>
References: <84160@nixpkgs.nixlore.dev> <84160.patch.3ceefd208642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84160#discussion_r402962790
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1229,6 +1229,8 @@ in
>      libqmatrixclient_0_5
>      libqmatrixclient;
>  
> +  libQuotient = libsForQt5.callPackage ../development/libraries/libQuotient {};
> +
>    inherit (libsForQt5.callPackage ../applications/networking/instant-messengers/quaternion { })

```suggestion
  quaternion = libsForQt5.callPackage ../applications/networking/instant-messengers/quaternion { };
```
