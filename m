From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python2Packages.nixpart0 doesn't build
Date: Tue, 09 Jun 2020 00:03:48 +0000
Message-ID: <86403.c640950164@nixpkgs.nixlore.dev>
In-Reply-To: <86403@nixpkgs.nixlore.dev>
References: <86403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86403#issuecomment-640950164
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For easier finding with Google for others:

This happens on 20.03 when `nixops` tries to build `nix/hetzner-bootstrap.nix` when formatting Hetzner disks via the Hetzner rescue system.

The derivations it's going to try to build are:

```
lvm2-2.02.106.drv
dmraid-1.0.0.rc15.drv
parted-3.1.drv
pyparted-3.10.drv
cryptsetup-1.6.3.drv
multipath-tools-0.4.9.drv
pyblock-0.53.drv
blivet-0.17-1.drv
nixpart-0.4.1.drv
hetzner-nixops-installer.drv
```
