From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: 262.2 -> 263
Date: Wed, 23 Dec 2026 05:35:18 +0000
Message-ID: <594575.rc5028209820@nixpkgs.nixlore.dev>
In-Reply-To: <594575.patch.ea096b433cab@nixpkgs.nixlore.dev>
References: <594575@nixpkgs.nixlore.dev> <594575.patch.ea096b433cab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594575#discussion_r5028209820
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223053518.LbH42HcESnZrmFFjdQNU6pS_pk14hT6bWFMQozccyTA@z>

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7176,10 +7186,12 @@ with pkgs;
> [...]
>      withRemote = false;
>      withResolved = false;
> +    withRust = false;
>      withShellCompletions = false;
>      withSysinstall = false;
>      withSysupdate = false;
>      withSysusers = false;
> +    withSleep = false;

Might want to disable storage here too
