From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: 2.79b -> 2.80
Date: Tue, 30 Jul 2019 23:15:05 +0000
Message-ID: <65606.rc308982256@nixpkgs.nixlore.dev>
In-Reply-To: <65606.rc308855126@nixpkgs.nixlore.dev>
References: <65606@nixpkgs.nixlore.dev> <65606.rc308855126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65606#discussion_r308982256
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17225,8 +17225,8 @@ in
>    bleachbit = callPackage ../applications/misc/bleachbit { };
>  
>    blender = callPackage  ../applications/misc/blender {
> -    pythonPackages = python35Packages;

Doesn't seem like there is any particular reason to stick to gcc6 (did blender recommend it for 2.79?)
