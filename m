From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to mount a USB-connected Android device
Date: Sat, 25 Feb 2017 22:47:01 +0000
Message-ID: <23186.c282518210@nixpkgs.nixlore.dev>
In-Reply-To: <23186@nixpkgs.nixlore.dev>
References: <23186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23186#issuecomment-282518210
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just successfully tested go-mtpfs:

```
$ mkdir ~/mnt && go-mtpfs ~/mnt
```

For this to work, the phone also needs to enable the MTP mode.
There is also an adb module in nixos now, which installs udev rules to use adb as user.
