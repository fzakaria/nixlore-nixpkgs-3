From: "erlandsona" <erlandsona@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wiki: Audio HOWTO
Date: Sun, 09 Oct 2016 05:32:05 +0000
Message-ID: <13213.c252465920@nixpkgs.nixlore.dev>
In-Reply-To: <13213@nixpkgs.nixlore.dev>
References: <13213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13213#issuecomment-252465920
X-GitHub-Login: erlandsona
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@garbas maybe you can help? I've got a Realtek surround sound system in my Acer Predator that I'm trying to configure pulseaudio to recognize but in all the different configurations I've tried, (will list) none have lead to any result but either the sound plays stereo through the subwoofers... or no sound at all.

`aplay -L` http://nixpaste.lbr.uno/-bxhVAO4
`aplay -l` http://nixpaste.lbr.uno/S5dHiiyz
You can see my configuration.nix @ https://bitbucket.org/erlandsona/.dotfiles/src/99b13076084f8f8938c93c82d230bcdcf7469a23/Nix/configuration.nix?at=master&fileviewer=file-view-default#configuration.nix-21

`nixos-version` => 16.09.695.45b2a6d (Flounder)
`nix-env --version` => (Nix) 1.11.4
