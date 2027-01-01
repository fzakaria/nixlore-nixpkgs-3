From: "supermarin" <supermarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cliamp: 2.5.0 -> 3.1.0
Date: Fri, 01 Jan 2027 23:42:49 +0000
Message-ID: <604975.c8293834018@nixpkgs.nixlore.dev>
In-Reply-To: <604975@nixpkgs.nixlore.dev>
References: <604975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604975#issuecomment-8293834018
X-GitHub-Login: supermarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broken: 

```
player: audio output unavailable: failed to suspend the speaker: oto: ALSA error at snd_pcm_hw_params: No such file or directory (cliamp outputs through ALSA; on a PipeWire or PulseAudio system install the ALSA bridge package: pipewire-alsa, pulseaudio-alsa, or libasound2-plugins on Debian/Ubuntu and WSL2. See docs/configuration.md)
```
