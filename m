From: "perlinm" <perlinm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos tries to start/stop "-.mount" target
Date: Wed, 11 Jan 2023 20:14:25 +0000
Message-ID: <4002.c1379430021@nixpkgs.nixlore.dev>
In-Reply-To: <4002@nixpkgs.nixlore.dev>
References: <4002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4002#issuecomment-1379430021
X-GitHub-Login: perlinm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get the same output as @smarwei if I run `sudo nixos-rebuild switch`.  Any idea what logs/commands I should look at to investigate further?

UPDATE: the problem went away after rebooting... :shrug:
