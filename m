From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iceshelf: init at unstable-2019-07-03
Date: Wed, 03 Jul 2019 18:41:05 +0000
Message-ID: <64235.rc300104356@nixpkgs.nixlore.dev>
In-Reply-To: <64235.patch.b7a1daf2bd7b@nixpkgs.nixlore.dev>
References: <64235@nixpkgs.nixlore.dev> <64235.patch.b7a1daf2bd7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64235#discussion_r300104356
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3702,6 +3702,8 @@ in
>  
>    icecast = callPackage ../servers/icecast { };
>  
> +  iceshelf = callPackage ../tools/backup/iceshelf { };

```suggestion
  iceshelf = callPackage ../tools/backup/iceshelf { python = python3; };
```
