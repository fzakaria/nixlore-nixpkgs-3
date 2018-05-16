From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] systemd.network: module fixes
Date: Wed, 16 May 2018 09:18:39 +0000
Message-ID: <40573.rc188557092@nixpkgs.nixlore.dev>
In-Reply-To: <40573.rc188515879@nixpkgs.nixlore.dev>
References: <40573@nixpkgs.nixlore.dev> <40573.rc188515879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40573#discussion_r188557092
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -94,7 +94,7 @@ let
>    checkNetwork = checkUnitConfig "Network" [
>      (assertOnlyFields [
>        "Description" "DHCP" "DHCPServer" "IPForward" "IPMasquerade" "IPv4LL" "IPv4LLRoute"
> -      "LLMNR" "MulticastDNS" "Domains" "Bond" "IPv6PrivacyExtensions"

see above.
