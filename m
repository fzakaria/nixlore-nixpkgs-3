From: "jollheef" <jollheef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hostapd: use WPA2 instead of WPA1 by default
Date: Sat, 30 Jun 2018 11:34:15 +0000
Message-ID: <42709.rc199320513@nixpkgs.nixlore.dev>
In-Reply-To: <42709.rc199320259@nixpkgs.nixlore.dev>
References: <42709@nixpkgs.nixlore.dev> <42709.rc199320259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42709#discussion_r199320513
X-GitHub-Login: jollheef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1809.xml b/nixos/doc/manual/release-notes/rl-1809.xml
> @@ -330,6 +330,11 @@ inherit (pkgs.nixos {
>       will be added to <literal>environment.systemPackages</literal>.
>      </para>
>     </listitem>
> +   <listitem>
> +    <para>
> +      The module <option>services.networking.hostapd</option> now use WPA2 by default.

Fixed.
