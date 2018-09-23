From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluez-alsa: init at 1.3.1
Date: Sun, 23 Sep 2018 18:12:59 +0000
Message-ID: <47236.c423835943@nixpkgs.nixlore.dev>
In-Reply-To: <47236@nixpkgs.nixlore.dev>
References: <47236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47236#issuecomment-423835943
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47236&attempt_id=35dba6de-8005-47ce-aee7-512e9df31471)

Attempted: bluez-alsa

Partial log (click to expand)
```
shrinking /nix/store/lf15bfl4x9iss5jd7pjdj0vhw823zlna-bluez-alsa-1.3.0/lib/alsa-lib/libasound_module_ctl_bluealsa.so
shrinking /nix/store/lf15bfl4x9iss5jd7pjdj0vhw823zlna-bluez-alsa-1.3.0/lib/alsa-lib/libasound_module_pcm_bluealsa.so
shrinking /nix/store/lf15bfl4x9iss5jd7pjdj0vhw823zlna-bluez-alsa-1.3.0/bin/bluealsa-aplay
shrinking /nix/store/lf15bfl4x9iss5jd7pjdj0vhw823zlna-bluez-alsa-1.3.0/bin/hcitop
shrinking /nix/store/lf15bfl4x9iss5jd7pjdj0vhw823zlna-bluez-alsa-1.3.0/bin/bluealsa
shrinking /nix/store/lf15bfl4x9iss5jd7pjdj0vhw823zlna-bluez-alsa-1.3.0/bin/bluealsa-rfcomm
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lf15bfl4x9iss5jd7pjdj0vhw823zlna-bluez-alsa-1.3.0/lib  /nix/store/lf15bfl4x9iss5jd7pjdj0vhw823zlna-bluez-alsa-1.3.0/bin
patching script interpreter paths in /nix/store/lf15bfl4x9iss5jd7pjdj0vhw823zlna-bluez-alsa-1.3.0
checking for references to /build in /nix/store/lf15bfl4x9iss5jd7pjdj0vhw823zlna-bluez-alsa-1.3.0...
```
