From: "freeman42x" <freeman42x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Clarifications to NixOS installation steps
Date: Thu, 22 Aug 2019 23:32:20 +0000
Message-ID: <67261.rc316925398@nixpkgs.nixlore.dev>
In-Reply-To: <67261.rc316921777@nixpkgs.nixlore.dev>
References: <67261@nixpkgs.nixlore.dev> <67261.rc316921777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67261#discussion_r316925398
X-GitHub-Login: freeman42x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing.xml b/nixos/doc/manual/installation/installing.xml
> @@ -7,11 +7,11 @@
> [...]
>    <title>Booting the system</title>
> 
> -  <para>
> -   NixOS can be installed on BIOS or UEFI systems. The procedure for a UEFI
> -   installation is by and large the same as a BIOS installation. The
> -   differences are mentioned in the steps that follow.
> -  </para>
> +  <para>NixOS can be installed on systems using UEFI or MBR bios. The procedure for a UEFI

Good point, I will update it to what you specified
