From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ripcord: init at 0.4.23
Date: Tue, 18 Feb 2020 05:37:57 +0000
Message-ID: <80402.c587287513@nixpkgs.nixlore.dev>
In-Reply-To: <80402@nixpkgs.nixlore.dev>
References: <80402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80402#issuecomment-587287513
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bit at https://github.com/hlissner/dotfiles/blob/91fdcf590845632f2846a3fd39ad497738e829a8/packages/ripcord.nix#L23, is wholly unneeded if you read the documention on gtk3 apps and wrapGAppsHook https://nixos.org/nixpkgs/manual/#sec-language-gnome.
It's needed even in an FHS environment because we isolate gsettings schemas out of their FHS directory.
