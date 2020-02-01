From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update xfce docs
Date: Sat, 01 Feb 2020 00:39:10 +0000
Message-ID: <78839.rc373741311@nixpkgs.nixlore.dev>
In-Reply-To: <78839.patch.1687c355e729@nixpkgs.nixlore.dev>
References: <78839@nixpkgs.nixlore.dev> <78839.patch.1687c355e729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78839#discussion_r373741311
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/xfce.xml b/nixos/doc/manual/configuration/xfce.xml
> @@ -30,16 +30,6 @@
>    (system wide), put them into your
>    <xref linkend="opt-environment.systemPackages"/>.
>   </para>
> - <simplesect xml:id="sec-xfce-thunar-volumes">
> -  <title>Thunar Volume Support</title>

Maybe this was meant as a proxy for GVFS, when Thunar is used outside of Xfce?
