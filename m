From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] installation-device.nix: explain sshd usage, don't include clone-config
Date: Sun, 18 Aug 2019 00:01:54 +0000
Message-ID: <63773.rc314963519@nixpkgs.nixlore.dev>
In-Reply-To: <63773.rc314963352@nixpkgs.nixlore.dev>
References: <63773@nixpkgs.nixlore.dev> <63773.rc314963352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63773#discussion_r314963519
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/profiles/installation-device.xml b/nixos/doc/manual/configuration/profiles/installation-device.xml
> @@ -6,33 +6,31 @@
> [...]
> +  and <link linkend="opt-documentation.nixos.enable">NixOS</link> are
> +  forcefully enabled (to override the
>    <link linkend="sec-profile-minimal">Minimal profile</link> preference); the
> -  NixOS manual is shown automatically on TTY 8, sudo and udisks are disabled.
> -  Autologin is enabled as root.
> +  NixOS manual is shown automatically on TTY 8, udisks is disabled.
> +  Autologin is enabled as <literal>nixos</literal> user, while passwordless
> +  <literal>sudo</literal> is possible.

yes, but a tad late. I reshuffled things a bit, might look better now.
