From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trac: init at 1.4
Date: Fri, 01 Nov 2019 17:58:16 +0000
Message-ID: <72455.rc341686307@nixpkgs.nixlore.dev>
In-Reply-To: <72455.patch.94e92dd7144f@nixpkgs.nixlore.dev>
References: <72455@nixpkgs.nixlore.dev> <72455.patch.94e92dd7144f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72455#discussion_r341686307
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2881,6 +2881,8 @@ in
>    tsm-client = callPackage ../tools/backup/tsm-client { jdk8 = null; };
>    tsm-client-withGui = callPackage ../tools/backup/tsm-client { };
>  
> +  trac = pythonPackages.callPackage ../tools/misc/trac { };

would be nice nice for upstream to have a python3 supported installation....
```suggestion
  trac = pythonPackages.callPackage ../tools/misc/trac { };
```
