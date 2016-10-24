From: "DerTim1" <DerTim1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openldap: set configDir as null
Date: Mon, 24 Oct 2016 05:57:51 +0000
Message-ID: <19795.rc84624318@nixpkgs.nixlore.dev>
In-Reply-To: <19795.rc84596170@nixpkgs.nixlore.dev>
References: <19795@nixpkgs.nixlore.dev> <19795.rc84596170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19795#discussion_r84624318
X-GitHub-Login: DerTim1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/openldap.nix b/nixos/modules/services/databases/openldap.nix
> @@ -55,7 +55,7 @@ in
>  
>        configDir = mkOption {
>          type = types.path;

#eb3f23d Works for me on Nixos Channel 16.09 (with and without configDir set to a path)
