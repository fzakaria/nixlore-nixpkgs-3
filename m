From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nixpkgs: virtualbox docs update
Date: Fri, 18 Jan 2019 03:50:31 +0000
Message-ID: <54247.rc248920608@nixpkgs.nixlore.dev>
In-Reply-To: <54247.patch.cc4c5a1304bd@nixpkgs.nixlore.dev>
References: <54247@nixpkgs.nixlore.dev> <54247.patch.cc4c5a1304bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54247#discussion_r248920608
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing-virtualbox-guest.xml b/nixos/doc/manual/installation/installing-virtualbox-guest.xml
> @@ -77,7 +77,10 @@
>    Shared folders can be given a name and a path in the host system in the
>    VirtualBox settings (Machine / Settings / Shared Folders, then click on the
>    "Add" icon). Add the following to the
> -  <literal>/etc/nixos/configuration.nix</literal> to auto-mount them:
> +  <literal>/etc/nixos/configuration.nix</literal> to auto-mount them. If you
> +   do not add <literal>"nofail"</literal>, the system will no boot properly.

Could it be added to the snippet that follows? Otherwise it gets a bit confusing as to where to add "nofail".
