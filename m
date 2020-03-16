From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/opendkim: Deprecate configFile in favor of settings option
Date: Mon, 16 Mar 2020 19:39:39 +0000
Message-ID: <82379.rc393268141@nixpkgs.nixlore.dev>
In-Reply-To: <82379.rc392892865@nixpkgs.nixlore.dev>
References: <82379@nixpkgs.nixlore.dev> <82379.rc392892865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82379#discussion_r393268141
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/opendkim.nix b/nixos/modules/services/mail/opendkim.nix
> @@ -91,6 +104,22 @@ in {
>  
>    config = mkIf cfg.enable {
>  
> +    services.opendkim.settings = {

Sounds good, did that
