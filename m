From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Manual: reviews partitioning steps
Date: Wed, 03 Oct 2018 15:51:36 +0000
Message-ID: <47697.rc222365668@nixpkgs.nixlore.dev>
In-Reply-To: <47697.patch.6cfbf403ca32@nixpkgs.nixlore.dev>
References: <47697@nixpkgs.nixlore.dev> <47697.patch.6cfbf403ca32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47697#discussion_r222365668
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing.xml b/nixos/doc/manual/installation/installing.xml
> @@ -4,119 +4,213 @@
> [...]
> +   </para>
> +  </section>
> +
> +  <section xml:id="sec-installation-partitioning-formatting">
> +   <title>Formatting</title>
> +
> +   <para>
> +    Use the following commands:

How is a new user supposed to decide between the filesystems? Maybe a quick recommendation ("if you don't know what you're doing just stick to ext4") and a link to further reading would help.
