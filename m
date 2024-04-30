From: "abloch" <abloch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No obvious way to view manual in NixOS 18.09 VirtualBox image
Date: Tue, 30 Apr 2024 03:19:29 +0000
Message-ID: <46537.c2084299328@nixpkgs.nixlore.dev>
In-Reply-To: <46537@nixpkgs.nixlore.dev>
References: <46537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46537#issuecomment-2084299328
X-GitHub-Login: abloch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer - isn't adding firefox to the graphical profile a bit too intrusive and unjustified?

I think [graphical](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/profiles/graphical.nix) should remain  very narrow (only plasma5, sddm and pulseaudio). firefox is a web-browser, this far exceeds what I'd expect from a minimal graphical profile
