From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Harmonize Gnome3 Defaults
Date: Sat, 31 Aug 2019 21:20:34 +0000
Message-ID: <67522.rc319736641@nixpkgs.nixlore.dev>
In-Reply-To: <67522.patch.266db0820ef4@nixpkgs.nixlore.dev>
References: <67522@nixpkgs.nixlore.dev> <67522.patch.266db0820ef4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67522#discussion_r319736641
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1909.xml b/nixos/doc/manual/release-notes/rl-1909.xml
> @@ -57,6 +57,64 @@
> [...]
> +      disable options or use <option>environment.gnome3.excludePackages</option> which only excluded the optional applications.
> +      <option>environment.gnome3.excludePackages</option> is now unguarded, it can exclude any package installed with <option>environment.systemPackages</option>
> +      in the GNOME 3 module.
> +    </para>
> +   </listitem>
> +   <listitem>
> +    <para>
> +     Orthoganal to the previous changes to the GNOME 3 desktop manager module, we've updated all default services and applications

gonal
