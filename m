From: "sneak" <sneak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installation over serial via syslinux is unecessarily fiddly
Date: Wed, 30 Sep 2020 09:08:50 +0000
Message-ID: <58198.c701265223@nixpkgs.nixlore.dev>
In-Reply-To: <58198@nixpkgs.nixlore.dev>
References: <58198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58198#issuecomment-701265223
X-GitHub-Login: sneak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FWIW, I think the installer already does this. 

It does not.  VNCing in and running `systemctl start serial-getty@ttyS0` makes it show up, though.  

The only output from the system via serial is:

```
Loading /boot/bzImage... ok
Loading /boot/initrd...ok
```

...and that's it.
