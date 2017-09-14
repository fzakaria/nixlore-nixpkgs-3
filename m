From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixcloud.email:_a_simple_yet_powerful_abstracti?= =?utf-8?q?on_for_a_basic_mailser=E2=80=A6?=
Date: Thu, 14 Sep 2017 12:43:43 +0000
Message-ID: <29366.rc138881801@nixpkgs.nixlore.dev>
In-Reply-To: <29366.patch.d2c0513b469f@nixpkgs.nixlore.dev>
References: <29366@nixpkgs.nixlore.dev> <29366.patch.d2c0513b469f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29366#discussion_r138881801
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/nixcloud-email.nix b/nixos/modules/services/mail/nixcloud-email.nix
> @@ -0,0 +1,362 @@
> [...]
> +            enableACME = true;
> +            #serverName = "mail.nix.lt";
> +            serverName = cfg.hostname;
> +            # TODO: - implement this additional hook 
> +            #       - use reload instead of restart
> +            #acmePostRun =
> +            #''
> +            # FIXME hier reicht ggf. reload

needs translation.
