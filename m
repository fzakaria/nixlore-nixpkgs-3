From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert restrictive validation behavior for DM/WM defaults in the X module
Date: Sat, 17 Mar 2018 21:14:03 +0000
Message-ID: <37276.rc175270340@nixpkgs.nixlore.dev>
In-Reply-To: <37276.patch.fe7bd828a1cb@nixpkgs.nixlore.dev>
References: <37276@nixpkgs.nixlore.dev> <37276.patch.fe7bd828a1cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37276#discussion_r175270340
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1803.xml b/nixos/doc/manual/release-notes/rl-1803.xml
> @@ -247,14 +247,6 @@ following incompatible changes:</para>
>        overhead of a go package having non-versioned dependencies.
>      </para>
>    </listitem>
> -  <listitem>
> -    <para>
> -      When using <option>services.xserver.libinput</option> (enabled by default in GNOME),

This is from https://github.com/NixOS/nixpkgs/pull/31995, it should not be removed.
