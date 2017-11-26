From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirt: Can't migrate a VM to NixOS
Date: Sun, 26 Nov 2017 22:08:33 +0000
Message-ID: <32086.c347042520@nixpkgs.nixlore.dev>
In-Reply-To: <32086@nixpkgs.nixlore.dev>
References: <32086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32086#issuecomment-347042520
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Details:

```
Unable to migrate guest: Cannot check QEMU binary /usr/bin/kvm-spice: No such file or directory

Traceback (most recent call last):
  File "/usr/share/virt-manager/virtManager/asyncjob.py", line 90, in cb_wrapper
    callback(asyncjob, *args, **kwargs)
  File "/usr/share/virt-manager/virtManager/migrate.py", line 438, in _async_migrate
    meter=meter)
  File "/usr/share/virt-manager/virtManager/domain.py", line 1488, in migrate
    self._backend.migrate(libvirt_destconn, flags, None, interface, 0)
  File "/usr/lib/python2.7/dist-packages/libvirt.py", line 1535, in migrate
    if ret is None:raise libvirtError('virDomainMigrate() failed', dom=self)
libvirtError: Cannot check QEMU binary /usr/bin/kvm-spice: No such file or directory
```
