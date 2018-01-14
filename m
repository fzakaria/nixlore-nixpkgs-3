From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission: fix RCE via dns rebinding attach
Date: Sun, 14 Jan 2018 23:45:15 +0000
Message-ID: <33874.r88699065@nixpkgs.nixlore.dev>
In-Reply-To: <33874@nixpkgs.nixlore.dev>
References: <33874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33874#pullrequestreview-88699065
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success for system: x86_64-darwin

```
make[2]: Entering directory '/private/tmp/nix-build-transmission-2.92.drv-0/transmission-2.92'
make[2]: Nothing to be done for 'install-exec-am'.
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-transmission-2.92.drv-0/transmission-2.92'
make[1]: Leaving directory '/private/tmp/nix-build-transmission-2.92.drv-0/transmission-2.92'
post-installation fixup
gzipping man pages under /nix/store/v5apahijqm42raxiinhgbh8133f8vxnf-transmission-2.92/share/man/
stripping (with flags -S) in /nix/store/v5apahijqm42raxiinhgbh8133f8vxnf-transmission-2.92/bin
patching script interpreter paths in /nix/store/v5apahijqm42raxiinhgbh8133f8vxnf-transmission-2.92
/nix/store/v5apahijqm42raxiinhgbh8133f8vxnf-transmission-2.92
```
