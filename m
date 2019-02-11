From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rtl-sdr does not install udev rules on NixOS
Date: Mon, 11 Feb 2019 21:24:19 +0000
Message-ID: <55552.c462500098@nixpkgs.nixlore.dev>
In-Reply-To: <55552@nixpkgs.nixlore.dev>
References: <55552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55552#issuecomment-462500098
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can not reproduce the error on NixOS 18.09 (neither on unstable)
@jparris did you blacklist the DVB driver?
```
boot.blacklistedKernelModules = [ "dvb_usb_rtl28xxu" ];
```
