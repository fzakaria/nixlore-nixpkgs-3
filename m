From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unifi frequently gives errors on `nixos-rebuild switch`
Date: Wed, 06 Oct 2021 00:26:28 +0000
Message-ID: <61424.c935140812@nixpkgs.nixlore.dev>
In-Reply-To: <61424@nixpkgs.nixlore.dev>
References: <61424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61424#issuecomment-935140812
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just updated to nixos-21.05-small and got the same errors.

```
reloading the following units: dbus.service, dev-hugepages.mount, dev-mqueue.mount, firewall.service, sys-kernel-debug.mount, var-lib-unifi-bin.mount, var-lib-unifi-data.mount, var-lib-unifi-dl.mount, var-lib-unifi-lib.mount
var-lib-unifi-bin.mount is not active, cannot reload.
var-lib-unifi-data.mount is not active, cannot reload.
var-lib-unifi-dl.mount is not active, cannot reload.
var-lib-unifi-lib.mount is not active, cannot reload.
```
