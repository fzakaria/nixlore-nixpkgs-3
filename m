From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_opendkim:_automated_key_generation_(no_manual_c?= =?utf-8?q?hanges_for_service_ini=E2=80=A6?=
Date: Fri, 15 Sep 2017 16:51:52 +0000
Message-ID: <29365.rc139198515@nixpkgs.nixlore.dev>
In-Reply-To: <29365.rc139188061@nixpkgs.nixlore.dev>
References: <29365@nixpkgs.nixlore.dev> <29365.rc139188061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29365#discussion_r139198515
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/opendkim.nix b/nixos/modules/services/mail/opendkim.nix
> @@ -57,9 +59,13 @@ in {
>          '';
>        };
>  
> -      keyFile = mkOption {
> +      keyPath = mkOption {

ok, will fix that, thanks for pointing out!
