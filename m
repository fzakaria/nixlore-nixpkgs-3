From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vk-messenger: init
Date: Sun, 26 Aug 2018 18:54:53 +0000
Message-ID: <45605.rc212835596@nixpkgs.nixlore.dev>
In-Reply-To: <45605.rc212742286@nixpkgs.nixlore.dev>
References: <45605@nixpkgs.nixlore.dev> <45605.rc212742286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45605#discussion_r212835596
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/vk-messenger/default.nix b/pkgs/applications/networking/instant-messengers/vk-messenger/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +, udev, libnotify }:
> +
> +stdenv.mkDerivation rec {
> +  name = "vk-messenger-3.9.0";
> +  src = {
> +    name = "${name}.deb";
> +    i686-linux = fetchurl {
> +      url = "https://desktop.userapi.com/get_last?platform=linux32&branch=master&packet=deb";

@dotlambda ok, I'll try to find packages archives
