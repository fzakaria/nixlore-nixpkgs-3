From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Keyboard backlight doesn't work
Date: Fri, 26 Apr 2019 18:30:21 +0000
Message-ID: <59421.c487156964@nixpkgs.nixlore.dev>
In-Reply-To: <59421@nixpkgs.nixlore.dev>
References: <59421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59421#issuecomment-487156964
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried but it didn't worked :disappointed: 

1. added `acpilight` and `hardware.brightnessctl.enable = true;` to [my config](https://gitlab.com/pinage404/nixos_config/commit/d8ae463d057d4c2daa2e5207629fda41da7a97a4)
1. did `nixos-rebuild switch`
1. reboot

And now `xbacklight -list` gives me this : 

```
intel_backlight
acpi_video0
input16::compose
phy0-led
input16::kana
input0::scrolllock
input16::scrolllock
input0::capslock
input16::capslock
input16::numlock
input0::numlock
```
