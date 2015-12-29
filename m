From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: for nixos-rebuild, old value of firewall.extraStopCommands should be used.
Date: Tue, 29 Dec 2015 14:07:50 +0000
Message-ID: <11966.c167796286@nixpkgs.nixlore.dev>
In-Reply-To: <11966@nixpkgs.nixlore.dev>
References: <11966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11966#issuecomment-167796286
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we agree that `ExecStop` should always be executed prior to updating the service? I can't see any reason for it to behave differently.
