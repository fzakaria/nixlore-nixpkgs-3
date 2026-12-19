From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dux-edit: init at 2.2.1
Date: Sat, 19 Dec 2026 19:17:13 +0000
Message-ID: <604582.rc4989531462@nixpkgs.nixlore.dev>
In-Reply-To: <604582.rc4988889909@nixpkgs.nixlore.dev>
References: <604582@nixpkgs.nixlore.dev> <604582.rc4988889909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604582#discussion_r4989531462
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
> @@ -14,6 +14,10 @@
>  
>  - [Cloud Foundry CLI](https://github.com/cloudfoundry/cli), the command line client for Cloud Foundry, with declarative plugin management. Available as [programs.cloudfoundry-cli](#opt-programs.cloudfoundry-cli.enable).
>  
> +- [Dux Edit](https://github.com/duxlabs-dev/dux-edit), a text and document editor for Wayland.
> +  Available as [programs.dux-edit](#opt-programs.dux-edit.enable).
> +  By default, the module enables Polkit and the setuid `pkexec` wrapper so you can open and save files as an administrator.
> +

Okay I understand you now. Yep I agree it wasn't one of my smartest moves for sure.
