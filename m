From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RDY] kernel doc: explain how to configure custom kernel
Date: Tue, 15 May 2018 09:39:48 +0000
Message-ID: <29944.rc188225077@nixpkgs.nixlore.dev>
In-Reply-To: <29944.patch.118af76cffeb@nixpkgs.nixlore.dev>
References: <29944@nixpkgs.nixlore.dev> <29944.patch.118af76cffeb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29944#discussion_r188225077
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/linux-kernel.xml b/nixos/doc/manual/configuration/linux-kernel.xml
> @@ -66,6 +66,58 @@ nixpkgs.config.packageOverrides = pkgs:
>    sets the kernel’s TCP keepalive time to 120 seconds. To see the available
>    parameters, run <command>sysctl -a</command>.
>   </para>
> + <section>
> +  <title>Configure your kernel</title>

I would title this `Building a customized kernel` or something like that.
