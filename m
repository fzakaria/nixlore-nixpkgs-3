From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update 20.03 release notes regarding upower
Date: Tue, 17 Mar 2020 00:09:16 +0000
Message-ID: <82665.rc393377602@nixpkgs.nixlore.dev>
In-Reply-To: <82665.rc392690265@nixpkgs.nixlore.dev>
References: <82665@nixpkgs.nixlore.dev> <82665.rc392690265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82665#discussion_r393377602
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2003.xml b/nixos/doc/manual/release-notes/rl-2003.xml
> @@ -100,7 +100,9 @@ services.xserver.displayManager.defaultSession = "xfce+icewm";
>     <listitem>
>      <para>
>      UPower's configuration is now managed by NixOS and can be customized
> -    via <option>services.upower</option>.
> +    via <option>services.upower</option>. Stand-alone usage of
> +    <literal>UPower</literal> requires the enabled module instead
> +    of just <xref linkend="opt-environment.systemPackages"/>.

Updated accordingly.
