From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pax: init at 0.4.0
Date: Tue, 08 Jan 2019 17:16:39 +0000
Message-ID: <53660.rc246080323@nixpkgs.nixlore.dev>
In-Reply-To: <53660.patch.9d01ef98d008@nixpkgs.nixlore.dev>
References: <53660@nixpkgs.nixlore.dev> <53660.patch.9d01ef98d008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53660#discussion_r246080323
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8929,6 +8929,8 @@ in
>  
>    patchelfUnstable = lowPrio (callPackage ../development/tools/misc/patchelf/unstable.nix { });
>  
> +  pax = callPackage ../development/tools/pax { };

```suggestion
  pax-rs = callPackage ../development/tools/pax-rs { };
```
