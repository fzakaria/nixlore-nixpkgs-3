From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install polybar with i3 support using `--arg i3Support`
Date: Mon, 20 May 2019 18:03:54 +0000
Message-ID: <61724.c494091495@nixpkgs.nixlore.dev>
In-Reply-To: <61724@nixpkgs.nixlore.dev>
References: <61724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61724#issuecomment-494091495
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce this issue, I ran
`nix-build --arg i3Support true -A polybar`
and then ran `result/bin/polybar -v
```
polybar 3.3.1

+alsa -curl +i3 -mpd +network(libnl) -pulseaudio +xkeyboard
```
is this not what is expected?
