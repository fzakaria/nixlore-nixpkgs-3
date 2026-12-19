From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dux-edit: init at 2.2.1
Date: Sat, 19 Dec 2026 16:52:11 +0000
Message-ID: <604582.rc4988889909@nixpkgs.nixlore.dev>
In-Reply-To: <604582.patch.804973e2c373@nixpkgs.nixlore.dev>
References: <604582@nixpkgs.nixlore.dev> <604582.patch.804973e2c373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604582#discussion_r4988889909
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219165211.reoiTWbJ9PdJ-8cjXjCw8RuuYk7A-LQ0xTfBcpbs4Tc@z>

> diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
> @@ -14,6 +14,10 @@
>  
>  - [Cloud Foundry CLI](https://github.com/cloudfoundry/cli), the command line client for Cloud Foundry, with declarative plugin management. Available as [programs.cloudfoundry-cli](#opt-programs.cloudfoundry-cli.enable).
>  
> +- [Dux Edit](https://github.com/duxlabs-dev/dux-edit), a text and document editor for Wayland.
> +  Available as [programs.dux-edit](#opt-programs.dux-edit.enable).
> +  By default, the module enables Polkit and the setuid `pkexec` wrapper so you can open and save files as an administrator.
> +

It’s like saying, "Hey! With my editor, you can actively compromise the security of your entire operating system! Isn't that a great feature? Everyone should have it!" — No. No, that is not something anyone should just have. Making this a rand notice in a release note doesn't make it better.
