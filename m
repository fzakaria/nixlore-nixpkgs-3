From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: 12.7.5 -> 12.7.6
Date: Tue, 03 Mar 2020 20:01:40 +0000
Message-ID: <80062.rc387261288@nixpkgs.nixlore.dev>
In-Reply-To: <80062.rc387176249@nixpkgs.nixlore.dev>
References: <80062@nixpkgs.nixlore.dev> <80062.rc387176249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80062#discussion_r387261288
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitlab/gitaly/deps.nix b/pkgs/applications/version-management/gitlab/gitaly/deps.nix
> @@ -1319,8 +1319,8 @@
>      fetch = {
>        type = "git";
>        url = "https://github.com/ugorji/go";
> -      rev = "v1.1.4";
> -      sha256 = "0ma2qvn5wqvjidpdz74x832a813qnr1cxbx6n6n125ak9b3wbn5w";
> +      rev = "d75b2dcb6bc8";

This rev seems to be some commits before `v1.1.2`, so a downgrade. I don't know why `vgo2nix` generated things that way.
