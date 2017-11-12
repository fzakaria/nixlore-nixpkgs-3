From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/eval-config: document NIXOS_EXTRA_MODULE_PATH
Date: Sun, 12 Nov 2017 21:25:09 +0000
Message-ID: <31418.rc150424063@nixpkgs.nixlore.dev>
In-Reply-To: <31418.patch.1cc97befd555@nixpkgs.nixlore.dev>
References: <31418@nixpkgs.nixlore.dev> <31418.patch.1cc97befd555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31418#discussion_r150424063
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/importing-modules.xml b/nixos/doc/manual/development/importing-modules.xml
> @@ -0,0 +1,82 @@
> [...]
> +         xmlns:xlink="http://www.w3.org/1999/xlink"
> +         xmlns:xi="http://www.w3.org/2001/XInclude"
> +         version="5.0"
> +         xml:id="sec-importing-modules">
> +
> +<title>Importing Modules</title>
> +
> +<para>Sometimes NixOS modules exist outside of Nixpkgs, and you want

Avoid using "you".
> Modules that exist outside of Nixpkgs can be imported in a NixOS configuration.
