From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brotab: init at 0.0.5
Date: Tue, 19 Nov 2019 21:36:01 +0000
Message-ID: <73777.rc348180926@nixpkgs.nixlore.dev>
In-Reply-To: <73777.patch.052c10372538@nixpkgs.nixlore.dev>
References: <73777@nixpkgs.nixlore.dev> <73777.patch.052c10372538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73777#discussion_r348180926
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18130,6 +18130,8 @@ in
>  
>    browsh = callPackage ../applications/networking/browsers/browsh { };
>  
> +  brotab = callPackage ../tools/misc/brotab { };

related to other change :)
```suggestion
  brotab = callPackage ../tools/misc/brotab {
    python = python3;
  };
```
