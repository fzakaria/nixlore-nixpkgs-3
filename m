From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] _3llo: init at 0.3.0
Date: Sat, 27 Jul 2019 11:20:10 +0000
Message-ID: <65370.rc307962369@nixpkgs.nixlore.dev>
In-Reply-To: <65370.patch.0ad356811438@nixpkgs.nixlore.dev>
References: <65370@nixpkgs.nixlore.dev> <65370.patch.0ad356811438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65370#discussion_r307962369
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -435,6 +435,8 @@ in
>  
>    _0x0 = callPackage ../tools/misc/0x0 { };
>  
> +  _3llo = callPackage ../applications/misc/3llo { };

Would this be a better fit for `tools` since it's such a small program?

##### also note this is already in the `### TOOLS` section and not `### APPLICATIONS`
