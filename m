From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rss2email module: init
Date: Wed, 07 Nov 2018 21:48:24 +0000
Message-ID: <49228.rc231689689@nixpkgs.nixlore.dev>
In-Reply-To: <49228.patch.0483ce0eeeb7@nixpkgs.nixlore.dev>
References: <49228@nixpkgs.nixlore.dev> <49228.patch.0483ce0eeeb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49228#discussion_r231689689
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/rss2email.nix b/nixos/modules/services/mail/rss2email.nix
> @@ -0,0 +1,214 @@
> [...]
> +            imap-auth = false;
> +            imap-username = "username";
> +            imap-password = "password";
> +            imap-server = "imap.yourisp.net";
> +            imap-port = 143;
> +            imap-ssl = false;
> +            imap-mailbox = "INBOX";
> +            verbose = "warning";

Now that we don't encode the default in the module anymore, I think this here should be removed as well and potentially link to some upstream default docs if available.
