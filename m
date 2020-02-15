From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Xerox Phaser P3250 cups driver
Date: Sat, 15 Feb 2020 20:48:37 +0000
Message-ID: <80202.rc379855232@nixpkgs.nixlore.dev>
In-Reply-To: <80202.patch.9dcbc6330373@nixpkgs.nixlore.dev>
References: <80202@nixpkgs.nixlore.dev> <80202.patch.9dcbc6330373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80202#discussion_r379855232
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -1061,6 +1061,16 @@
> [...]
> +  brcha = {
> +    email = "brcha@yandex.com";
> +    github = "brcha";
> +    githubId = 37037;
> +    name = "Filip Brcic";
> +    keys = [{
> +      longkeyid = "rsa2048/0x0123456789ABCDEF";
> +      fingerprint = "AAAA BBBB CCCC DDDD EEEE  FFFF 0000 1111 2222 3333";

I doubt this fingerprint is correct ;-)
