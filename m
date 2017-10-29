From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] install documentation: document boot.loader.grub.useOSProber
Date: Sun, 29 Oct 2017 11:13:37 +0000
Message-ID: <30911.rc147577869@nixpkgs.nixlore.dev>
In-Reply-To: <30911.patch.8a77a30bc187@nixpkgs.nixlore.dev>
References: <30911@nixpkgs.nixlore.dev> <30911.patch.8a77a30bc187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30911#discussion_r147577869
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing.xml b/nixos/doc/manual/installation/installing.xml
> @@ -140,6 +140,11 @@
>      the GRUB boot loader is to be installed.  Without it, NixOS cannot
>      boot.</para>
> 
> +    <para>If you have other operating systems running on your machine before

Good idea. Do try to write without using *you*.

> Consider enabling the `boot.loader.grub.useOSProber` option to automatically add existing operating systems to the GRUB menu.
