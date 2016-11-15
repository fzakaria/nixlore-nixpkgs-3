From: "fubarbaz" <fubarbaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hp-setup is broken
Date: Tue, 15 Nov 2016 16:05:56 +0000
Message-ID: <20438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20438
X-GitHub-Login: fubarbaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
hp-setup 
Traceback (most recent call last):
  File "/nix/store/svcq6lq2j0lycmcr9c9j55y72fc338gw-hplip-3.16.5/share/hplip/setup.py", line 48, in <module>
    from base import device, utils, tui, models, module, services, os_utils
  File "/nix/store/svcq6lq2j0lycmcr9c9j55y72fc338gw-hplip-3.16.5/share/hplip/base/device.py", line 42, in <module>
    from . import status
  File "/nix/store/svcq6lq2j0lycmcr9c9j55y72fc338gw-hplip-3.16.5/share/hplip/base/status.py", line 33, in <module>
    import cupsext
ImportError: No module named cupsext
```
NixOS 16.09

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20438
