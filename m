From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grandorgue: init at 0.3.1-r2333
Date: Tue, 24 Mar 2020 13:13:01 +0000
Message-ID: <76824.c603230386@nixpkgs.nixlore.dev>
In-Reply-To: <76824@nixpkgs.nixlore.dev>
References: <76824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76824#issuecomment-603230386
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm....

```
$ ./result/bin/GrandOrgue
ALSA lib pcm.c:2635:(snd_pcm_open_noupdate) Unknown PCM cards.pcm.rear
ALSA lib pcm.c:2635:(snd_pcm_open_noupdate) Unknown PCM cards.pcm.center_lfe
ALSA lib pcm.c:2635:(snd_pcm_open_noupdate) Unknown PCM cards.pcm.side
ALSA lib pcm_route.c:869:(find_matching_chmap) Found no matching channel map
ALSA lib pcm_route.c:869:(find_matching_chmap) Found no matching channel map
ALSA lib pcm_route.c:869:(find_matching_chmap) Found no matching channel map
ALSA lib pcm_route.c:869:(find_matching_chmap) Found no matching channel map
ALSA lib pcm.c:2556:(snd_pcm_open_conf) Either /nix/store/5g0ynqislkmbjr0q9zn2pp6g0qw1wg9l-alsa-plugins-1.2.1/lib/alsa-lib/libasound_module_pcm_pulse.so cannot be opened or _snd_pcm_pulse_open was not defined inside
ALSA lib pcm.c:2556:(snd_pcm_open_conf) Either /nix/store/5g0ynqislkmbjr0q9zn2pp6g0qw1wg9l-alsa-plugins-1.2.1/lib/alsa-lib/libasound_module_pcm_pulse.so cannot be opened or _snd_pcm_pulse_open was not defined inside
ALSA lib control.c:1394:(snd_ctl_open_conf) Either /nix/store/5g0ynqislkmbjr0q9zn2pp6g0qw1wg9l-alsa-plugins-1.2.1/lib/alsa-lib/libasound_module_ctl_pulse.so cannot be opened or _snd_ctl_pulse_open was not defined inside
ALSA lib control.c:1394:(snd_ctl_open_conf) Either /nix/store/5g0ynqislkmbjr0q9zn2pp6g0qw1wg9l-alsa-plugins-1.2.1/lib/alsa-lib/libasound_module_ctl_pulse.so cannot be opened or _snd_ctl_pulse_open was not defined inside
ALSA lib control.c:1394:(snd_ctl_open_conf) Either /nix/store/5g0ynqislkmbjr0q9zn2pp6g0qw1wg9l-alsa-plugins-1.2.1/lib/alsa-lib/libasound_module_ctl_pulse.so cannot be opened or _snd_ctl_pulse_open was not defined inside
ALSA lib control.c:1394:(snd_ctl_open_conf) Either /nix/store/5g0ynqislkmbjr0q9zn2pp6g0qw1wg9l-alsa-plugins-1.2.1/lib/alsa-lib/libasound_module_ctl_pulse.so cannot be opened or _snd_ctl_pulse_open was not defined inside
ALSA lib control.c:1394:(snd_ctl_open_conf) Either /nix/store/5g0ynqislkmbjr0q9zn2pp6g0qw1wg9l-alsa-plugins-1.2.1/lib/alsa-lib/libasound_module_ctl_pulse.so cannot be opened or _snd_ctl_pulse_open was not defined inside
ALSA lib control.c:1394:(snd_ctl_open_conf) Either /nix/store/5g0ynqislkmbjr0q9zn2pp6g0qw1wg9l-alsa-plugins-1.2.1/lib/alsa-lib/libasound_module_ctl_pulse.so cannot be opened or _snd_ctl_pulse_open was not defined inside
ALSA lib control.c:1394:(snd_ctl_open_conf) Either /nix/store/5g0ynqislkmbjr0q9zn2pp6g0qw1wg9l-alsa-plugins-1.2.1/lib/alsa-lib/libasound_module_ctl_pulse.so cannot be opened or _snd_ctl_pulse_open was not defined inside
ALSA lib control.c:1394:(snd_ctl_open_conf) Either /nix/store/5g0ynqislkmbjr0q9zn2pp6g0qw1wg9l-alsa-plugins-1.2.1/lib/alsa-lib/libasound_module_ctl_pulse.so cannot be opened or _snd_ctl_pulse_open was not defined inside
zsh: segmentation fault (core dumped)  ./result/bin/GrandOrgue
```

I don't really know what to make of this.
