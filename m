From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rss2email module: init
Date: Sat, 10 Nov 2018 03:48:47 +0000
Message-ID: <49228.rc232440341@nixpkgs.nixlore.dev>
In-Reply-To: <49228.rc231689689@nixpkgs.nixlore.dev>
References: <49228@nixpkgs.nixlore.dev> <49228.rc231689689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49228#discussion_r232440341
X-GitHub-Login: Ekleog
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

Indeed, and actually these are in the manpage… or should be, if rss2email had had a release in the last 3 years. Well, with @Profpatsch we now have access to rss2email, so should be able to cleanup and make a release as soon as we get some time :)

I've pointed to the online `r2e.1` for the time being.
