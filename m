From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add GNOME3 ISO, Don't run graphical installer ISOs as root
Date: Thu, 08 Aug 2019 07:48:50 +0000
Message-ID: <66313.rc311897675@nixpkgs.nixlore.dev>
In-Reply-To: <66313.patch.da25ab2f676b@nixpkgs.nixlore.dev>
References: <66313@nixpkgs.nixlore.dev> <66313.patch.da25ab2f676b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66313#discussion_r311897675
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing.xml b/nixos/doc/manual/installation/installing.xml
> @@ -29,13 +29,14 @@
> [...]
> +   The <literal>live</literal> user account has an empty password so you
> +   can use <command>sudo</command> without a password.
>    </para>
> 
>    <para>
>     If you downloaded the graphical ISO image, you can run <command>systemctl
> -   start display-manager</command> to start KDE. If you want to continue on the
> +   start display-manager</command> to start the DE. If you want to continue on the

I think we should write this out instead of using a relatively rare abbreviation — maybe "the graphical environment".
