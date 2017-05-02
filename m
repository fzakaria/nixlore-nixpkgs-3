From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS option boot.extraModprobeConfig not avaible in initrd
Date: Tue, 02 May 2017 20:37:44 +0000
Message-ID: <25456.c298753750@nixpkgs.nixlore.dev>
In-Reply-To: <25456@nixpkgs.nixlore.dev>
References: <25456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25456#issuecomment-298753750
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the module is enabled in the kernel:

```
$ zgrep HID_APPLE /proc/config.gz
CONFIG_HID_APPLE=m
CONFIG_HID_APPLEIR=m
```
