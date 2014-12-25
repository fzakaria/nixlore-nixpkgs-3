From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Added Game_Music_Emu, a decoder plugin for mpd.
Date: Thu, 25 Dec 2014 04:40:38 +0000
Message-ID: <5431.c68086749@nixpkgs.nixlore.dev>
In-Reply-To: <5431@nixpkgs.nixlore.dev>
References: <5431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5431#issuecomment-68086749
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would recommend using the format:

```
version = "0.6.0";
name = "game-music-emu-${version}";
```

In all-packages.nix it should be titled game-music-emu, not libgme.  It is only referred to as libgme, but not named so.
http://packages.gentoo.org/package/media-libs/game-music-emu
