From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/weechat: add module
Date: Wed, 29 Aug 2018 15:51:30 +0000
Message-ID: <45728.rc213734866@nixpkgs.nixlore.dev>
In-Reply-To: <45728.rc213717064@nixpkgs.nixlore.dev>
References: <45728@nixpkgs.nixlore.dev> <45728.rc213717064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45728#discussion_r213734866
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/weechat.nix b/nixos/modules/services/misc/weechat.nix
> @@ -0,0 +1,103 @@
> [...]
> +      example = literalExample ''
> +        [
> +          { name = "share/jabber.py"; script = pkgs.weechat-xmpp }
> +        ]
> +      '';
> +    };
> +    sessionName = mkOption {
> +      description = "Name of the `screen' session for weechat.";

not sure though. I've seen this fairly often in the Nix(OS) context including descriptions for options and wanted to be convenient. But feel free to correct me, I'm not sure about this :)
