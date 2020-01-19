From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Replace simp-le with lego and support DNS-01 challenge
Date: Sun, 19 Jan 2020 16:43:11 +0000
Message-ID: <77578.rc368306886@nixpkgs.nixlore.dev>
In-Reply-To: <77578.patch.769fbf92541d@nixpkgs.nixlore.dev>
References: <77578@nixpkgs.nixlore.dev> <77578.patch.769fbf92541d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77578#discussion_r368306886
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.xml b/nixos/modules/security/acme.xml
> @@ -7,7 +7,7 @@
>   <para>
>    NixOS supports automatic domain validation &amp; certificate retrieval and
>    renewal using the ACME protocol. This is currently only implemented by and
> -  for Let's Encrypt. The alternative ACME client <literal>simp_le</literal> is
> +  for Let's Encrypt. The alternative ACME client <literal>LEGo</literal> is

Where did you get that capitalisation from?
