From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apmplanner-2: 2.0.26 -> 2.0.27-rc1
Date: Sat, 11 May 2019 07:47:57 +0000
Message-ID: <60473.rc283086493@nixpkgs.nixlore.dev>
In-Reply-To: <60473.patch.a670a8dbb1bc@nixpkgs.nixlore.dev>
References: <60473@nixpkgs.nixlore.dev> <60473.patch.a670a8dbb1bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60473#discussion_r283086493
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22709,7 +22709,7 @@ in
>  
>    ### SCIENCE/ROBOTICS
>  
> -  apmplanner2 = libsForQt59.callPackage ../applications/science/robotics/apmplanner2 { };
> +  apmplanner2 = libsForQt511.callPackage ../applications/science/robotics/apmplanner2 { };

```suggestion
  apmplanner2 = libsForQt5.callPackage ../applications/science/robotics/apmplanner2 { };
```
