From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Make Nixpkgs docs less frustrating to hack on
Date: Sun, 25 Mar 2018 19:39:19 +0000
Message-ID: <37749.rc176951415@nixpkgs.nixlore.dev>
In-Reply-To: <37749.patch.67f9d2425ded@nixpkgs.nixlore.dev>
References: <37749@nixpkgs.nixlore.dev> <37749.patch.67f9d2425ded@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37749#discussion_r176951415
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing.xml b/doc/contributing.xml
> @@ -6,12 +6,28 @@
> [...]
> +<screen>
> +  $ cd /path/to/nixpkgs/doc
> +  $ nix-shell
> +  [nix-shell]$ make
> +</screen>
> +
> +<para>If you experience problems, run <command>xmloscopy --docbook5
> +./manual.xml ./manual-full.xml</command> inside the nix-shell to help

small improvement idea: add a `make debug` shortcut command for that scenario
