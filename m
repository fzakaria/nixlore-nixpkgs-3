From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/tests: add check mariadb galera cluster
Date: Fri, 03 Apr 2020 15:01:14 +0000
Message-ID: <84136.rc403068540@nixpkgs.nixlore.dev>
In-Reply-To: <84136.patch.300c3f99905a@nixpkgs.nixlore.dev>
References: <84136@nixpkgs.nixlore.dev> <84136.patch.300c3f99905a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84136#discussion_r403068540
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -172,6 +172,7 @@ in
>    magnetico = handleTest ./magnetico.nix {};
>    magic-wormhole-mailbox-server = handleTest ./magic-wormhole-mailbox-server.nix {};
>    mailcatcher = handleTest ./mailcatcher.nix {};
> +  mariadbGalera = handleTest ./mysql/mariadb-galera.nix {};

```suggestion
  mariadb-galera = handleTest ./mysql/mariadb-galera.nix {};
```
