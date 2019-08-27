From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] magnetico: init package and service
Date: Tue, 27 Aug 2019 19:35:11 +0000
Message-ID: <64738.rc318259634@nixpkgs.nixlore.dev>
In-Reply-To: <64738.r280423884@nixpkgs.nixlore.dev>
References: <64738@nixpkgs.nixlore.dev> <64738.r280423884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64738#discussion_r318259634
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/magnetico.nix b/nixos/modules/services/networking/magnetico.nix
> @@ -0,0 +1,211 @@
> [...]
> +        enabled, in the format <literal>username:hash</literal>. If unset no
> +        authentication will be required.
> +
> +        Usernames must start with a lowercase ([a-z]) ASCII character, might
> +        contain non-consecutive underscores except at the end, and consists of
> +        small-case a-z characters and digits 0-9.  The
> +        <literal>htpasswd</literal> tool from the <package>apacheHttpd
> +        </package> package may be used to generate the hash: <literal>htpasswd

There's `<command></command>` for commands, also for the `credentialsFile` option
