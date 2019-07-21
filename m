From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/xserver: add option to install custom xkb layouts
Date: Sun, 21 Jul 2019 14:19:12 +0000
Message-ID: <47764.rc305620417@nixpkgs.nixlore.dev>
In-Reply-To: <47764.patch.e91f0c38c098@nixpkgs.nixlore.dev>
References: <47764@nixpkgs.nixlore.dev> <47764.patch.e91f0c38c098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47764#discussion_r305620417
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/x-windows.xml b/nixos/doc/manual/configuration/x-windows.xml
> @@ -157,4 +159,123 @@
> [...]
> +  keycodesFile = /path/to/media-sym;
> +}
> +</programlisting>
> +  <note>
> +  <para>
> +   The function <literal>pkgs.writeText &lt;filename&gt; &lt;content&gt;
> +   </literal> can be useful if you prefer to keep the layout definitions
> +   inside the NixOS configuraiton.

configura**ti**on
