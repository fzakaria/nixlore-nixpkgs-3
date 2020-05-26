From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ergo: init at 3.2.5
Date: Tue, 26 May 2020 19:01:37 +0000
Message-ID: <88881.rc430639590@nixpkgs.nixlore.dev>
In-Reply-To: <88881.patch.fdc48e5c7eec@nixpkgs.nixlore.dev>
References: <88881@nixpkgs.nixlore.dev> <88881.patch.fdc48e5c7eec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88881#discussion_r430639590
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ergo.nix b/nixos/modules/services/networking/ergo.nix
> @@ -0,0 +1,141 @@
> [...]
> +      name = cfg.user;
> +      group = cfg.group;
> +      description = "Ergo daemon user";
> +      home = cfg.dataDir;
> +      isSystemUser = true;
> +    };
> +
> +    users.groups.${cfg.group} = {};

What does this do?
