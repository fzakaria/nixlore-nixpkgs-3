From: "fubarbaz" <fubarbaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hp-setup is broken
Date: Thu, 17 Nov 2016 09:50:28 +0000
Message-ID: <20438.c261202166@nixpkgs.nixlore.dev>
In-Reply-To: <20438@nixpkgs.nixlore.dev>
References: <20438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20438#issuecomment-261202166
X-GitHub-Login: fubarbaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't work yet on 16.09.git.80aef86 (Flounder).
```
 hp-setup 
Traceback (most recent call last):
  File "/run/current-system/sw/bin/hp-setup", line 48, in <module>
    from base import device, utils, tui, models, module, services, os_utils
  File "/nix/store/i7kkg79ax0sbnrayzkfawhn3cpz11lwn-python2.7-hplip-3.16.5/share/hplip/base/device.py", line 42, in <module>
    from . import status
  File "/nix/store/i7kkg79ax0sbnrayzkfawhn3cpz11lwn-python2.7-hplip-3.16.5/share/hplip/base/status.py", line 33, in <module>
    import cupsext
ImportError: No module named cupsext
```
