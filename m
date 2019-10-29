From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos: add python testing support
Date: Tue, 29 Oct 2019 10:38:39 +0000
Message-ID: <71684.rc340000577@nixpkgs.nixlore.dev>
In-Reply-To: <71684.rc339604123@nixpkgs.nixlore.dev>
References: <71684@nixpkgs.nixlore.dev> <71684.rc339604123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71684#discussion_r340000577
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -0,0 +1,680 @@
> [...]
> +        self.connected = False
> +        self.pid = None
> +        self.socket = None
> +        self.monitor = None
> +        self.logger = args['log']
> +        self.allow_reboot = args.get('allowReboot', False)
> +
> +    def create_startcommand(self, args):

@flokli i incorporated some of the suggestions, but i would like to discuss others. Can you maybe send me a message via matrix/irc? I hang out in the nixos channels with the nick "jonge".
