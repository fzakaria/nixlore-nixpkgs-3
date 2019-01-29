From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mautrix-telegram: init at 0.4.0.post1
Date: Tue, 29 Jan 2019 22:00:11 +0000
Message-ID: <54893.rc252035712@nixpkgs.nixlore.dev>
In-Reply-To: <54893.patch.9cc5a4832924@nixpkgs.nixlore.dev>
References: <54893@nixpkgs.nixlore.dev> <54893.patch.9cc5a4832924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54893#discussion_r252035712
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/telethon-session-sqlalchemy/default.nix b/pkgs/development/python-modules/telethon-session-sqlalchemy/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    sha256 = "b392096b14e5cdc4040d3900cc2be7847b160ed77e5c861a6bd07d75d8e17a85";
> +  };
> +
> +  propagatedBuildInputs = [
> +    sqlalchemy
> +  ];
> +
> +  doCheck = false;

Why?
