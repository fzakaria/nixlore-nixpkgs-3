From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools.pullImage: Skopeo pulls images by digest
Date: Sun, 22 Apr 2018 22:56:39 +0000
Message-ID: <38371.rc183254672@nixpkgs.nixlore.dev>
In-Reply-To: <38371.patch.66b4812a9210@nixpkgs.nixlore.dev>
References: <38371@nixpkgs.nixlore.dev> <38371.patch.66b4812a9210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38371#discussion_r183254672
X-GitHub-Login: Mic92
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

Ok this was already done. It should also mention that hashes will change.
