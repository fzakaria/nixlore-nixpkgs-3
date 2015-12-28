From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: for nixos-rebuild, old value of firewall.extraStopCommands should be used.
Date: Mon, 28 Dec 2015 14:43:02 +0000
Message-ID: <11966.c167582321@nixpkgs.nixlore.dev>
In-Reply-To: <11966@nixpkgs.nixlore.dev>
References: <11966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11966#issuecomment-167582321
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems broader than just `firewall`, since `extraStopCommands` just gets appended to the script that runs in systemd's `ExecStop`.
