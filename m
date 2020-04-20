From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Xerox Phaser P3250 cups driver
Date: Mon, 20 Apr 2020 03:26:31 +0000
Message-ID: <80202.rc411068541@nixpkgs.nixlore.dev>
In-Reply-To: <80202.patch.9dcbc6330373@nixpkgs.nixlore.dev>
References: <80202@nixpkgs.nixlore.dev> <80202.patch.9dcbc6330373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80202#discussion_r411068541
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -1067,8 +1067,8 @@
>      githubId = 37037;
>      name = "Filip Brcic";
>      keys = [{
> -      longkeyid = "rsa2048/0x0123456789ABCDEF";
> -      fingerprint = "AAAA BBBB CCCC DDDD EEEE  FFFF 0000 1111 2222 3333";
> +      longkeyid = "rsa4096/0x96577BD3C105EDA4";

Please squash this commit with the first one and make sure that it is signed with this key. Note that adding keys to the maintainer record is optional.
