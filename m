From: "womfoo" <womfoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openldap: set configDir as null
Date: Sun, 23 Oct 2016 13:56:51 +0000
Message-ID: <19795.rc84596447@nixpkgs.nixlore.dev>
In-Reply-To: <19795.rc84596170@nixpkgs.nixlore.dev>
References: <19795@nixpkgs.nixlore.dev> <19795.rc84596170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19795#discussion_r84596447
X-GitHub-Login: womfoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/openldap.nix b/nixos/modules/services/databases/openldap.nix
> @@ -55,7 +55,7 @@ in
>  
>        configDir = mkOption {
>          type = types.path;

thanks TIL about `types.nullOr` I'll followup on this when I get time later next week.
