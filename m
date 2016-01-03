From: "geraldus" <geraldus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VirtualBox hangs system
Date: Sun, 03 Jan 2016 14:43:28 +0000
Message-ID: <12108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12108
X-GitHub-Login: geraldus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, this is second time I'm facing this issue: VirtualBox often hangs my host NixOS entirely.  First time this happened while running guest Ubuntu, now when installing guest Windows.

Nix channel is set to 15.09.  VirualBox was installed according to wiki:

``` nix
{
virtualisation.virtualbox.host.enable = true;
nixpkgs.config.virtualbox.enableExtensionPack = true;
}
```

Extensions were downloaded manually.
What other useful information could I provide?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12108
