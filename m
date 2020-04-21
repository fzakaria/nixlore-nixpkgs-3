From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-networkd: add DHCPServer test
Date: Tue, 21 Apr 2020 14:12:35 +0000
Message-ID: <73505.rc412220803@nixpkgs.nixlore.dev>
In-Reply-To: <73505.rc412216208@nixpkgs.nixlore.dev>
References: <73505@nixpkgs.nixlore.dev> <73505.rc412216208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73505#discussion_r412220803
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -300,6 +300,8 @@ in
>    systemd-networkd-vrf = handleTest ./systemd-networkd-vrf.nix {};
>    systemd-networkd = handleTest ./systemd-networkd.nix {};
>    systemd-nspawn = handleTest ./systemd-nspawn.nix {};
> +  systemd-networkd-dhcpserver = handleTest ./systemd-networkd-dhcpserver.nix {};
> +  systemd-networkd-wireguard = handleTest ./systemd-networkd-wireguard.nix {};

Ah, I think I messed up the rebase, and included a now-deleted test. Fixed.
