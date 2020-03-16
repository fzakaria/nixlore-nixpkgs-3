From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update 20.03 release notes regarding upower
Date: Mon, 16 Mar 2020 00:41:17 +0000
Message-ID: <82665.rc392733245@nixpkgs.nixlore.dev>
In-Reply-To: <82665.rc392690265@nixpkgs.nixlore.dev>
References: <82665@nixpkgs.nixlore.dev> <82665.rc392690265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82665#discussion_r392733245
X-GitHub-Login: nh2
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

I'd put it in both given that it fixes a segfault; better safe than sorry for people to notice it.
