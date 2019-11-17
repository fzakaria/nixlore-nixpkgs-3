From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-networkd: add DHCPServer test
Date: Sun, 17 Nov 2019 12:14:00 +0000
Message-ID: <73505.rc347132946@nixpkgs.nixlore.dev>
In-Reply-To: <73505.patch.0a49d329cb34@nixpkgs.nixlore.dev>
References: <73505@nixpkgs.nixlore.dev> <73505.patch.0a49d329cb34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73505#discussion_r347132946
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-networkd-dhcpserver.nix b/nixos/tests/systemd-networkd-dhcpserver.nix
> @@ -0,0 +1,61 @@
> +# This test predominantly tests systemd-networkd DHCP server, by
> +# setting up a DHCP server and client, and ensuring they are mutually
> +# reachable via the DHCP allocated address.
> +import ./make-test.nix ({pkgs, ...}: {

` import ./make-test-python.nix ({pkgs, ...}: { `
