From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] incron: init at 0.5.12
Date: Wed, 29 Aug 2018 14:31:05 +0000
Message-ID: <45638.rc213701434@nixpkgs.nixlore.dev>
In-Reply-To: <45638.rc213695914@nixpkgs.nixlore.dev>
References: <45638@nixpkgs.nixlore.dev> <45638.rc213695914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45638#discussion_r213701434
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/incron.nix b/nixos/modules/services/monitoring/incron.nix
> @@ -0,0 +1,102 @@
> [...]
> +          Users allowed to use incrontab.
> +
> +          If empty then no user will be allowed to have their own incrontab.
> +          If null then will defer to <option>deny</option>.
> +          If both <option>allow</option> and <option>deny</option> are null
> +          then all users will be allowed to have their own incrontab.
> +        '';
> +      };

Just tested building the manual and it appears to have succeeded.
