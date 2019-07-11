From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fwupd: 1.2.3 -> 1.2.8
Date: Thu, 11 Jul 2019 13:45:21 +0000
Message-ID: <56390.c510492003@nixpkgs.nixlore.dev>
In-Reply-To: <56390@nixpkgs.nixlore.dev>
References: <56390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56390#issuecomment-510492003
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This pull has become security critical for users of Logitech Unifying Devices, since fwupd before v1.2.7 has a bug, that prevents updating of the dongle.
> 
> [hughsie/fwupd#1139](https://github.com/hughsie/fwupd/issues/1139)
> [hughsie/fwupd@b62c3a4](https://github.com/hughsie/fwupd/commit/b62c3a4fae1104c4a1052adc7b3196afa8c33307)
> 
> A backport to NixOS 19.03 would therefore be much appreciated.
> 
> https://www.heise.de/ct/artikel/Logitech-keyboards-and-mice-vulnerable-to-extensive-cyber-attacks-4464533.html
> https://www.cvedetails.com/cve/CVE-2019-13052/



> This pull has become security critical for users of Logitech Unifying Devices, since fwupd before v1.2.7 has a bug, that prevents updating of the dongle.
> 
> [hughsie/fwupd#1139](https://github.com/hughsie/fwupd/issues/1139)
> [hughsie/fwupd@b62c3a4](https://github.com/hughsie/fwupd/commit/b62c3a4fae1104c4a1052adc7b3196afa8c33307)
> 
> A backport to NixOS 19.03 would therefore be much appreciated.
> 
> https://www.heise.de/ct/artikel/Logitech-keyboards-and-mice-vulnerable-to-extensive-cyber-attacks-4464533.html
> https://www.cvedetails.com/cve/CVE-2019-13052/

In that case it would be good to open an issue describing this.
For the case of `19.03` we probably can't backport this pr because I'm guessing
it's backwards compatability is low.
