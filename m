From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Manual: reviews partitioning steps
Date: Wed, 03 Oct 2018 15:53:28 +0000
Message-ID: <47697.rc222366337@nixpkgs.nixlore.dev>
In-Reply-To: <47697.patch.6cfbf403ca32@nixpkgs.nixlore.dev>
References: <47697@nixpkgs.nixlore.dev> <47697.patch.6cfbf403ca32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47697#discussion_r222366337
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing.xml b/nixos/doc/manual/installation/installing.xml
> @@ -169,242 +263,249 @@
> [...]
> -    <filename>hardware-configuration.nix</filename> is included from
> -    <filename>configuration.nix</filename> and will be overwritten by future
> -    invocations of <command>nixos-generate-config</command>; thus, you
> -    generally should not modify it.)
> -   </para>
> -   <note>
> +     If you’re using the graphical ISO image, other editors may be available
> +     (such as <command>vim</command>). If you have network access, you can also

Is `vim` really exclusive to the graphical image? Should we maybe advertise a graphical editor here?
