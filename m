From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stretchly: init at 0.19.1
Date: Tue, 16 Apr 2019 23:49:17 +0000
Message-ID: <59383.rc276034171@nixpkgs.nixlore.dev>
In-Reply-To: <59383.rc275938212@nixpkgs.nixlore.dev>
References: <59383@nixpkgs.nixlore.dev> <59383.rc275938212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59383#discussion_r276034171
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/stretchly/default.nix b/pkgs/applications/misc/stretchly/default.nix
> @@ -0,0 +1,139 @@
> [...]
> +      stretchly is a cross-platform electron app that reminds you to take
> +      breaks when working on your computer. By default, it runs in your tray
> +      and displays a reminder window containing an idea for a microbreak for 20
> +      seconds every 10 minutes. Every 30 minutes, it displays a window
> +      containing an idea for a longer 5 minute break.
> +    '';
> +    homepage = https://hovancik.net/stretchly;
> +    downloadPage = https://hovancik.net/stretchly/downloads/;

I'm not actually sure what this is used for.  I copied the basic format of this derivation from the derivation for `workrave`, which had `downloadPage` set.

Looking in the [nixpkgs manual](https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes), `downloadPage` is "The page where a link to the current version can be found. Example: https://ftp.gnu.org/gnu/hello/".

https://hovancik.net/stretchly/downloads/ seems to be the official page to provide links to the current version of `stretchly`.
