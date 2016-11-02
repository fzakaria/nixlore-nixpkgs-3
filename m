From: "pjones" <pjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vsftpd service: add extraConfig option, set anon_root
Date: Wed, 02 Nov 2016 18:36:55 +0000
Message-ID: <20069.rc86213323@nixpkgs.nixlore.dev>
In-Reply-To: <20069.rc86054449@nixpkgs.nixlore.dev>
References: <20069@nixpkgs.nixlore.dev> <20069.rc86054449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20069#discussion_r86213323
X-GitHub-Login: pjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/vsftpd.nix b/nixos/modules/services/networking/vsftpd.nix
> @@ -163,6 +167,13 @@ in
>          description = "Anonymous write umask.";
>        };
>  
> +      extraConfig = mkOption {
> +        type = types.string;

Great idea.  Updated commit.
