From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice starts with warnings
Date: Mon, 14 May 2018 19:40:37 +0000
Message-ID: <39831.c388937793@nixpkgs.nixlore.dev>
In-Reply-To: <39831@nixpkgs.nixlore.dev>
References: <39831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39831#issuecomment-388937793
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using `libreoffice.libreoffice` from unstable as specified above.

```
/nix/store/yjcya0dni8k63asghwk2crfkllxsy5j5-libreoffice-5.4.6.2/bin $ env -i PATH=$PATH LOCALE_ARCHIVE=$LOCALE_ARCHIVE DISPLAY=$DISPLAY HOME=$HOME LC_ALL=de_DE.UTF-8 ./libreoffice /nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash: warning: setlocale: LC_ALL: cannot change locale (de_DE.UTF-8)
/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash: warning: setlocale: LC_ALL: cannot change locale (de_DE.UTF-8)
/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh: warning: setlocale: LC_ALL: cannot change locale (de_DE.UTF-8)
/nix/store/yjcya0dni8k63asghwk2crfkllxsy5j5-libreoffice-5.4.6.2/bin/.soffice-wrapped: line 160: warning: setlocale: LC_ALL: cannot change locale (de_DE.UTF-8)

```
