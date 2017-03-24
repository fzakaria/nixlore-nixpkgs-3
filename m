From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Virtualbox VMs unable to open Pulseaudio device
Date: Fri, 24 Mar 2017 02:46:56 +0000
Message-ID: <24259.c288918621@nixpkgs.nixlore.dev>
In-Reply-To: <24259@nixpkgs.nixlore.dev>
References: <24259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24259#issuecomment-288918621
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And indeed:
```
deepfire@andromedae:~$ strings /nix/store/fghwfmxdv91w1qj1p0sq55k9zrgak1aw-virtualbox-5.1.14/libexec/virtualbox/VBoxDD.so | grep libpulse
libpulse.so.0
```
