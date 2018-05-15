From: "wfranzini" <wfranzini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minor improvement to nix installation instructions
Date: Tue, 15 May 2018 05:58:33 +0000
Message-ID: <40521.rc188172235@nixpkgs.nixlore.dev>
In-Reply-To: <40521.rc188124341@nixpkgs.nixlore.dev>
References: <40521@nixpkgs.nixlore.dev> <40521.rc188124341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40521#discussion_r188172235
X-GitHub-Login: wfranzini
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

@matthewbauer the motivation for the PR is not to avoid bashisms, just to make the 
documentation correct even if the user 's shell is not bash.  Since the command use bash
I've assumed the install script requires bash.
