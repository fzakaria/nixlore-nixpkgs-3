From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/mailman: lots of big improvements
Date: Thu, 30 Jan 2020 18:16:05 +0000
Message-ID: <77444.rc373111510@nixpkgs.nixlore.dev>
In-Reply-To: <77444.patch.360c252e8f84@nixpkgs.nixlore.dev>
References: <77444@nixpkgs.nixlore.dev> <77444.patch.360c252e8f84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77444#discussion_r373111510
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2003.xml b/nixos/doc/manual/release-notes/rl-2003.xml
> @@ -490,6 +490,52 @@ auth required pam_succeed_if.so uid >= 1000 quiet
> [...]
> +       </listitem>
> +       <listitem>
> +         <para>
> +           The <option>services.mailman.hyperkittyApiKey</option>
> +           option has been removed.  This is because having an option
> +           for the Hyperkitty API key meant that the API key would be
> +           stored in the world-readable Nix store, which was a
> +           security vulnerability.  A new Hyperkitty will be generated

A new Hyperkitty will be generated, or a new Hyperkitty API key?
