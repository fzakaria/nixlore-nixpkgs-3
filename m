From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openldap: set configDir as null
Date: Sun, 23 Oct 2016 14:01:09 +0000
Message-ID: <19795.rc84596522@nixpkgs.nixlore.dev>
In-Reply-To: <19795.rc84596170@nixpkgs.nixlore.dev>
References: <19795@nixpkgs.nixlore.dev> <19795.rc84596170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19795#discussion_r84596522
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/openldap.nix b/nixos/modules/services/databases/openldap.nix
> @@ -55,7 +55,7 @@ in
>  
>        configDir = mkOption {
>          type = types.path;

fixed: https://github.com/NixOS/nixpkgs/commit/eb3f23d9bafbaad93aa0a52bc8caf84b3b7b9b76
