From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mirakurun: init at 3.3.0
Date: Mon, 10 Aug 2020 13:27:52 +0000
Message-ID: <48740.rc467902574@nixpkgs.nixlore.dev>
In-Reply-To: <48740.rc467622032@nixpkgs.nixlore.dev>
References: <48740@nixpkgs.nixlore.dev> <48740.rc467622032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48740#discussion_r467902574
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/mirakurun.nix b/nixos/modules/services/video/mirakurun.nix
> @@ -0,0 +1,153 @@
> [...]
> +              overflowTimeLimit = 30000;
> +            };
> +          '';
> +          description = ''
> +            Options for server.yml.
> +
> +            Documentation:
> +            https://github.com/Chinachu/Mirakurun/blob/master/doc/Configuration.md

Fixed
