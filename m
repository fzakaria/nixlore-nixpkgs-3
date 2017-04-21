From: "alecmev" <alecmev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/xserver: Changed xrandrHeads to support corresponding monitor section configuration in Xorg
Date: Fri, 21 Apr 2017 08:18:52 +0000
Message-ID: <15353.rc112636157@nixpkgs.nixlore.dev>
In-Reply-To: <15353.patch.d7a8876c13f7@nixpkgs.nixlore.dev>
References: <15353@nixpkgs.nixlore.dev> <15353.patch.d7a8876c13f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15353#discussion_r112636157
X-GitHub-Login: alecmev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1709.xml b/nixos/doc/manual/release-notes/rl-1709.xml
> @@ -17,7 +17,14 @@ has the following highlights: </para>
>        A consequence is that UIDs and GIDs are no longer reused.
>      </para>
>    </listitem>
> -
> +  <listitem>

I believe this needs `<para></para>`?
