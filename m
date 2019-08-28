From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clonehero: init at 0.23.2.2
Date: Wed, 28 Aug 2019 19:36:06 +0000
Message-ID: <67643.c525891340@nixpkgs.nixlore.dev>
In-Reply-To: <67643@nixpkgs.nixlore.dev>
References: <67643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67643#issuecomment-525891340
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't display anything for me. Startup logs
```
Found path: /home/andy/.local/share/clonehero/clonehero
Mono path[0] = '/home/andy/.local/share/clonehero/clonehero_Data/Managed'
Mono config path = '/home/andy/.local/share/clonehero/clonehero_Data/MonoBleedingEdge/etc'
Preloaded 'ScreenSelector.so'
Preloaded 'libbass.so'
Preloaded 'libdiscord-rpc.so'
Unable to preload the following plugins:
        libbass_fx.so
Display 0 '2369M 23"': 1920x1080 (primary device).
Display 1 '2276WM 22"': 1920x1080 (secondary device).
Display 2 '2276WM 22"': 1920x1080 (secondary device).
Loading player data from /home/andy/.local/share/clonehero/clonehero_Data/data.unity3d
Logging to /home/andy/.config/unity3d/srylain Inc_/Clone Hero/Player.log
ALSA lib pulse.c:243:(pulse_connect) PulseAudio: Unable to connect: Connection refused
```
and opens a fullscreen monocolor (dark green/blue) window.

Assuming I'll get this working, I also have an XBox360 Wireless and a redoctane USB controller to test this with.
