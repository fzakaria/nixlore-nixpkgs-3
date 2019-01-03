From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] argtable: init at 2.13
Date: Thu, 03 Jan 2019 19:58:03 +0000
Message-ID: <53007.rc245115779@nixpkgs.nixlore.dev>
In-Reply-To: <53007.rc245041710@nixpkgs.nixlore.dev>
References: <53007@nixpkgs.nixlore.dev> <53007.rc245041710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53007#discussion_r245115779
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -577,6 +577,8 @@ in
>  
>    argtable = callPackage ../tools/misc/argtable {};

Only the attribute name is used by other derivations. So, you can change the directory path.
