From: "uku3lig" <uku3lig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/jay: init modules and add myself as maintainers list
Date: Fri, 25 Dec 2026 17:06:56 +0000
Message-ID: <600167.rc5056205464@nixpkgs.nixlore.dev>
In-Reply-To: <600167.patch.ebd3f73f11ee@nixpkgs.nixlore.dev>
References: <600167@nixpkgs.nixlore.dev> <600167.patch.ebd3f73f11ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600167#discussion_r5056205464
X-GitHub-Login: uku3lig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225170656.AamgxT6rhx10fDrxvKQGsGG6ljmjHGLBXPjkmHmcGIw@z>

> diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
> @@ -24,6 +24,14 @@
>  
>  - [makima](https://github.com/cyber-sushi/makima), a daemon to remap keyboards, mice, controllers and tablets. Available as [services.makima](#opt-services.makima.enable).
>  
> +- [Cloud Foundry CLI](https://github.com/cloudfoundry/cli), the command line client for Cloud Foundry, with declarative plugin management. Available as [programs.cloudfoundry-cli](#opt-programs.cloudfoundry-cli.enable).

You seem to have accidentally pulled in extra release notes, please remove them
