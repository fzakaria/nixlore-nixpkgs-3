From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] irony-server: init at 'same-version-as-irony-of-chosen-elpa`
Date: Sat, 21 Jan 2017 00:17:58 +0000
Message-ID: <21815.rc97180784@nixpkgs.nixlore.dev>
In-Reply-To: <21815.patch.7ceca3dbbc70@nixpkgs.nixlore.dev>
References: <21815@nixpkgs.nixlore.dev> <21815.patch.7ceca3dbbc70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21815#discussion_r97180784
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/irony-server/default.nix b/pkgs/development/tools/irony-server/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  ];
> +
> +  src = irony.src;
> +
> +  meta = {
> +    description = "The server part of irony.";
> +    homepage = "https://melpa.org/#/irony";
> +    license = lib.licenses.free;

missing `maintainers` and `platforms`
