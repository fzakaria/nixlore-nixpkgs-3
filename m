From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: move configuration to condigDir
Date: Mon, 05 Nov 2018 08:17:35 +0000
Message-ID: <47526.rc230661007@nixpkgs.nixlore.dev>
In-Reply-To: <47526.rc230631421@nixpkgs.nixlore.dev>
References: <47526@nixpkgs.nixlore.dev> <47526.rc230631421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47526#discussion_r230661007
X-GitHub-Login: rnhmjoj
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

Ah, thank you. I'll make a PR to fix this soon.
