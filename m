From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: add option to make systemd timer persistent
Date: Fri, 06 Dec 2019 17:24:40 +0000
Message-ID: <75056.rc354944878@nixpkgs.nixlore.dev>
In-Reply-To: <75056.patch.3cf535c18734@nixpkgs.nixlore.dev>
References: <75056@nixpkgs.nixlore.dev> <75056.patch.3cf535c18734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75056#discussion_r354944878
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
> @@ -250,6 +250,15 @@ in {
>              '';
>            };
> 
> +          persistent = mkOption {
> +            type = types.bool;
> +            description = ''
> +              Set the <literal>persistent</literal> option for

(nitpick) I guess it would be more obvious if `Persistent` is written :)
