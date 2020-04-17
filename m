From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Mark broken master
Date: Fri, 17 Apr 2020 09:45:38 +0000
Message-ID: <85417.rc410114138@nixpkgs.nixlore.dev>
In-Reply-To: <85417.patch.71f0413cf430@nixpkgs.nixlore.dev>
References: <85417@nixpkgs.nixlore.dev> <85417.patch.71f0413cf430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85417#discussion_r410114138
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/orangefs/default.nix b/pkgs/tools/filesystems/orangefs/default.nix
> @@ -57,5 +57,6 @@ stdenv.mkDerivation rec {
>      license = with licenses;  [ asl20 bsd3 gpl2 lgpl21 lgpl21Plus openldap ];
>      platforms = [ "x86_64-linux" ];
>      maintainers = with maintainers; [ markuskowa ];
> +    broken = true;

Problem is addressed in this open PR: https://github.com/NixOS/nixpkgs/pull/81980.
Please don't mark broken just yet.
