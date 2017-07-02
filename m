From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Infinite recursion after updating to 17.03
Date: Sun, 02 Jul 2017 22:48:40 +0000
Message-ID: <24170.c312521791@nixpkgs.nixlore.dev>
In-Reply-To: <24170@nixpkgs.nixlore.dev>
References: <24170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24170#issuecomment-312521791
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 you're right, I mean to say that the workaround is like this:
```
nixpkgs.config.platform = (import <nixpkgs/lib/systems/platforms.nix>).raspberrypi2;
```
I'm not really sure what I'm doing though, I just started with the configuration example [here](https://github.com/nixos-users/wiki/wiki/NixOS-on-ARM#nixos-installation--configuration).  I'll try your suggestion as soon as I can and see what happens.

Edit: linked to the wrong wiki, configuration example is [here](https://github.com/NixOS/nixos-hardware/blob/68e007ae7768711dc2a68f4399a01ec8f5a3ab9a/raspberry_pi/rpi2.nix)
