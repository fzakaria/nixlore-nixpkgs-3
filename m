From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minor improvement to nix installation instructions
Date: Wed, 16 May 2018 04:07:28 +0000
Message-ID: <40521.rc188498228@nixpkgs.nixlore.dev>
In-Reply-To: <40521.rc188124341@nixpkgs.nixlore.dev>
References: <40521@nixpkgs.nixlore.dev> <40521.rc188124341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40521#discussion_r188498228
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing-from-other-distro.xml b/nixos/doc/manual/installation/installing-from-other-distro.xml
> @@ -47,7 +47,7 @@
>      Short version:
>     </para>
>  <screen>
> -$ bash &lt;(curl https://nixos.org/nix/install)
> +$ curl https://nixos.org/nix/install | bash

It should support generic sh. This matches the instruction on https://nixos.org/nix/.
