From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: move configuration to condigDir
Date: Mon, 05 Nov 2018 04:21:53 +0000
Message-ID: <47526.rc230631421@nixpkgs.nixlore.dev>
In-Reply-To: <47526.patch.16f67637ba6a@nixpkgs.nixlore.dev>
References: <47526@nixpkgs.nixlore.dev> <47526.patch.16f67637ba6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47526#discussion_r230631421
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1903.xml b/nixos/doc/manual/release-notes/rl-1903.xml
> @@ -97,6 +97,16 @@
>         start org.nixos.nix-daemon</command>.
>        </para>
>       </listitem>
> +     <listitem>
> +      <para>
> +        The Syncthing state and configuration data has been moved from

@rnhmjoj This changelog entry was placed under the Nix 2.0 list, rather that the top level backwards incompatibilities list. It is easy to see the mistake rendered here: https://hydra.nixos.org/job/nixos/trunk-combined/nixos.manualHTML.x86_64-linux/latest/download-by-type/doc/manual/release-notes.html#sec-release-19.03-incompatibilities
