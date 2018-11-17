From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] trivial: random fixes
Date: Sat, 17 Nov 2018 11:07:08 +0000
Message-ID: <50491.rc234404837@nixpkgs.nixlore.dev>
In-Reply-To: <50491.patch.980043347d74@nixpkgs.nixlore.dev>
References: <50491@nixpkgs.nixlore.dev> <50491.patch.980043347d74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50491#discussion_r234404837
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/mr/default.nix b/pkgs/applications/version-management/mr/default.nix
> @@ -1,13 +1,13 @@
> [...]
>    name = "mr-${version}";
> +  version = "1.20180726";
>  
>    src = fetchgit {
>      url = "git://myrepos.branchable.com/";
> -    rev = "refs/tags/" + version;
> -    sha256 = "15i9bs2i25l7ibv530ghy8280kklcgm5kr6j86s7iwcqqckd0czp";
> +    rev = "0ad7a17bb455de1fec3b2375c7aac72ab2a22ac4";

Why? The version is tagged.
