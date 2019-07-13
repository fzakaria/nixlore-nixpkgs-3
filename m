From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spotify + PulseAudio : No Sound
Date: Sat, 13 Jul 2019 08:42:55 +0000
Message-ID: <64686.c511103210@nixpkgs.nixlore.dev>
In-Reply-To: <64686@nixpkgs.nixlore.dev>
References: <64686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64686#issuecomment-511103210
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can not reproduce this. I have the following pulseaudio setup
```
hardware = {
  pulseaudio = {
    enable = true;
    support32Bit = true;
    package = pkgs.pulseaudioFull;
  };
};
```
