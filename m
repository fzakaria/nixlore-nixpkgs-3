From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minor improvement to nix installation instructions
Date: Mon, 14 May 2018 23:05:34 +0000
Message-ID: <40521.rc188124341@nixpkgs.nixlore.dev>
In-Reply-To: <40521.patch.063ab771476b@nixpkgs.nixlore.dev>
References: <40521@nixpkgs.nixlore.dev> <40521.patch.063ab771476b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40521#discussion_r188124341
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

Let's just do ```sh``` if we're trying to avoid bashisms.
