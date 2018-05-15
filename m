From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Configuration not kept after reboot
Date: Tue, 15 May 2018 20:16:08 +0000
Message-ID: <40533.c389298889@nixpkgs.nixlore.dev>
In-Reply-To: <40533@nixpkgs.nixlore.dev>
References: <40533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40533#issuecomment-389298889
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After nixos-rebuild, can you figure out the location of google-music-player-desktop-player? I wonder if it is somehow installed in some directory that is getting removed.

```
command -v google-music-player-desktop-player
```
