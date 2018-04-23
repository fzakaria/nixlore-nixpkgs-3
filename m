From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools.pullImage: Skopeo pulls images by digest
Date: Mon, 23 Apr 2018 08:08:51 +0000
Message-ID: <38371.rc183306813@nixpkgs.nixlore.dev>
In-Reply-To: <38371.rc183254672@nixpkgs.nixlore.dev>
References: <38371@nixpkgs.nixlore.dev> <38371.rc183254672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38371#discussion_r183306813
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1809.xml b/nixos/doc/manual/release-notes/rl-1809.xml
> @@ -77,6 +77,8 @@ following incompatible changes:</para>
>  <itemizedlist>
>    <listitem>
>      <para>
> +      <literal>dockerTools.pullImage</literal> relies on image digest
> +      instead of image tag to download the image.

Done
