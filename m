From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] epgstation: init at 1.7.4
Date: Fri, 11 Sep 2020 14:23:16 +0000
Message-ID: <49413.rc487079515@nixpkgs.nixlore.dev>
In-Reply-To: <49413.patch.36c16fa7e310@nixpkgs.nixlore.dev>
References: <49413@nixpkgs.nixlore.dev> <49413.patch.36c16fa7e310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49413#discussion_r487079515
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/epgstation/default.nix b/nixos/modules/services/video/epgstation/default.nix
> @@ -0,0 +1,295 @@
> [...]
> +      default = { appenders = [ "stdout" ]; level = "info"; };
> +      system = { appenders = [ "stdout" ]; level = "info"; };
> +      access = { appenders = [ "stdout" ]; level = "info"; };
> +      stream = { appenders = [ "stdout" ]; level = "info"; };
> +    };
> +  };
> +
> +  defaultPassword = "INSECURE_GO_CHECK_CONFIGURATION_NIX\n";

Why the newline?
