From: "netixx" <netixx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openvswitch: 2.5.4 -> 2.12.0
Date: Thu, 15 Aug 2019 08:29:30 +0000
Message-ID: <53032.rc314217539@nixpkgs.nixlore.dev>
In-Reply-To: <53032.rc314012374@nixpkgs.nixlore.dev>
References: <53032@nixpkgs.nixlore.dev> <53032.rc314012374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53032#discussion_r314217539
X-GitHub-Login: netixx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/openvswitch.nix b/nixos/modules/virtualisation/openvswitch.nix
> @@ -42,6 +42,9 @@ in {
>        default = false;
>        description = ''
>          Whether to start racoon service for openvswitch.
> +        Supported only if openvswitch version is less than 2.6.0.

Yes they did: https://github.com/openvswitch/ovs/commit/2b02d770c4cb381ec32cd4b7b1e991c42b448884
