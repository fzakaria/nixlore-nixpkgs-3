From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ALSA permission errors after update
Date: Sat, 20 Dec 2014 06:07:05 +0000
Message-ID: <5408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5408
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Often if I `nixos-rebuild switch` and something gets updated (kernel?), I end up with:

```
ALSA lib pcm_direct.c:1137:(snd1_pcm_direct_initialize_poll_fd) unable to open timer 'hw:CLASS=3,SCLASS=0,CARD=1,DEV=7,SUBDEV=0'
ALSA lib pcm_dmix.c:1099:(snd_pcm_dmix_open) unable to initialize poll_fd
[ao/alsa] Playback open error: Permission denied
```

The workaround is to reboot but it is very annoying to do so.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5408
