From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Manual: reviews partitioning steps
Date: Thu, 04 Oct 2018 01:56:33 +0000
Message-ID: <47697.rc222518394@nixpkgs.nixlore.dev>
In-Reply-To: <47697.rc222513801@nixpkgs.nixlore.dev>
References: <47697@nixpkgs.nixlore.dev> <47697.rc222513801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47697#discussion_r222518394
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing.xml b/nixos/doc/manual/installation/installing.xml
> @@ -4,119 +4,213 @@
> [...]
> +
> +   <para>
> +    Once complete, you can follow with
> +    <xref linkend="sec-installation-partitioning-formatting"/>.
> +   </para>
> +  </section>
> +
> +  <section xml:id="sec-installation-partitioning-UEFI">

I alphabetized the listing! (Not really!)

Yeah, it might as well be first, since it's (now) the most common type.
