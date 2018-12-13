From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fwupd: 1.1.2 -> 1.2.1
Date: Thu, 13 Dec 2018 00:45:30 +0000
Message-ID: <48519.c446800176@nixpkgs.nixlore.dev>
In-Reply-To: <48519@nixpkgs.nixlore.dev>
References: <48519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48519#issuecomment-446800176
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failed locally for me with
```
Installing test firmware...
Decompressing…         [***************************************]
failed to add public keys to gpgme-v1.12.0 keyring: failed to load /etc/pki/fwupd/GPG-KEY-Linux-Foundation-Metadata: No such file or directory
FAIL: fwupd/fwupdmgr.test (Child process exited with code 1)
error: Attempt to end element "line" with "nest" tag at /nix/store/vpm0bbgi88jj52sq9kfnpif5jrmqxcr9-nixos-test-driver/lib/perl5/site_perl/Logger.pm line 53.
Attempt to end element "line" with "nest" tag at /nix/store/vpm0bbgi88jj52sq9kfnpif5jrmqxcr9-nixos-test-driver/lib/perl5/site_perl/Logger.pm line 53.
cleaning up
killing machine (pid 597)
Attempt to end element "line" with "logfile" tag at /nix/store/vpm0bbgi88jj52sq9kfnpif5jrmqxcr9-nixos-test-driver/lib/perl5/site_perl/Logger.pm line 27.
END failed--call queue aborted, <__ANONIO__> line 98.
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
builder for '/nix/store/3ac86f46d96zyjpsvqa5nyq0adsij4jl-vm-test-run-fwupd.drv' failed with exit code 22
error: build of '/nix/store/3ac86f46d96zyjpsvqa5nyq0adsij4jl-vm-test-run-fwupd.drv' failed
```
