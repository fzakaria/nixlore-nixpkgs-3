From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pwgen-secure: init at 0.9.1
Date: Wed, 31 Jul 2019 02:08:48 +0000
Message-ID: <65618.rc309013768@nixpkgs.nixlore.dev>
In-Reply-To: <65618.patch.db5aa011b89e@nixpkgs.nixlore.dev>
References: <65618@nixpkgs.nixlore.dev> <65618.patch.db5aa011b89e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65618#discussion_r309013768
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5164,6 +5164,8 @@ in
>  
>    pwgen = callPackage ../tools/security/pwgen { };
>  
> +  pwgen_secure = callPackage ../tools/security/pwgen_secure { };

```suggestion
  pwgen-secure = callPackage ../tools/security/pwgen_secure { };
```

Probably should rename the directory too.
