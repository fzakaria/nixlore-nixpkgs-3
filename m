From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Manual: reviews partitioning steps
Date: Thu, 04 Oct 2018 01:01:17 +0000
Message-ID: <47697.rc222512195@nixpkgs.nixlore.dev>
In-Reply-To: <47697.patch.6cfbf403ca32@nixpkgs.nixlore.dev>
References: <47697@nixpkgs.nixlore.dev> <47697.patch.6cfbf403ca32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47697#discussion_r222512195
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing.xml b/nixos/doc/manual/installation/installing.xml
> @@ -4,119 +4,213 @@
> [...]
> +  </para>
> +
> +  <para>
> +   The NixOS installer ships with different tools and interfaces to partition
> +   your drive. They include <command>fdisk</command>, <command>gdisk</command>,
> +   <command>cfdisk</command>, <command>cgdisk</command> and
> +   <command>parted</command>. While the example partitioning schemes use
> +   parted, any other tool can achieve the same results.

`<command>`?
