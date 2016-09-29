From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: User `pulse` is missing
Date: Thu, 29 Sep 2016 07:34:41 +0000
Message-ID: <5403.c250392687@nixpkgs.nixlore.dev>
In-Reply-To: <5403@nixpkgs.nixlore.dev>
References: <5403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5403#issuecomment-250392687
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This user gets added to the system, if a systemwide pulseaudio daemon is activated: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/config/pulseaudio.nix#L259

One solution would be to only include this to only activate it, when the service is activated.
