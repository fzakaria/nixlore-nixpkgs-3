From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] ZFS: Adding ZED configuration options
Date: Tue, 16 Jul 2019 16:53:41 +0000
Message-ID: <64306.rc304016034@nixpkgs.nixlore.dev>
In-Reply-To: <64306.patch.3d5daa99deff@nixpkgs.nixlore.dev>
References: <64306@nixpkgs.nixlore.dev> <64306.patch.3d5daa99deff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64306#discussion_r304016034
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -299,7 +496,116 @@ in
> [...]
> +
> +      pushbullet.accessToken = mkOption {
> +        type = types.nullOr types.str;
> +        default = null;
> +        description = ''
> +          Pushbullet access token.
> +          This grants full access to your account -- protect it accordingly!
> +          &#60;https://www.pushbullet.com/get-started&#62;

You need to use this syntax for links: `<link xlink:href="https://example.com"/>`
