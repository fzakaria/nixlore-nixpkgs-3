From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fff: init at 1.5
Date: Sun, 20 Jan 2019 22:29:55 +0000
Message-ID: <54388.rc249298784@nixpkgs.nixlore.dev>
In-Reply-To: <54388.patch.1691f369526e@nixpkgs.nixlore.dev>
References: <54388@nixpkgs.nixlore.dev> <54388.patch.1691f369526e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54388#discussion_r249298784
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9722,6 +9722,8 @@ in
>  
>    ffcast = callPackage ../tools/X11/ffcast { };
>  
> +  fff = callPackage ../applications/misc/fff { };

You put this into
```
### DEVELOPMENT / LIBRARIES
```
section. This belongs to
```
### APPLICATIONS
```
