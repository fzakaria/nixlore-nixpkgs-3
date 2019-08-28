From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lr: add myself (@kisik21) as maintainer
Date: Wed, 28 Aug 2019 18:00:05 +0000
Message-ID: <67642.rc318717261@nixpkgs.nixlore.dev>
In-Reply-To: <67642.patch.cd7142b28863@nixpkgs.nixlore.dev>
References: <67642@nixpkgs.nixlore.dev> <67642.patch.cd7142b28863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67642#discussion_r318717261
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -6640,6 +6640,16 @@
> [...]
>    };
> +  vika_nezrimaya = {
> +    email = "vika@fireburn.ru";
> +    github = "kisik21";
> +    githubId = 7953163;
> +    name = "Vika Shleina";
> +    keys = [{
> +      longkeyid = "rsa4096/0x5402B9B5497BACDB";

:heavy_check_mark: the longkeyid matches the key used to sign this commit
