From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Hydra] nixos tests often fails due to timeouts, blocking channel updates
Date: Mon, 21 Jan 2019 14:19:21 +0000
Message-ID: <53935.c456089307@nixpkgs.nixlore.dev>
In-Reply-To: <53935@nixpkgs.nixlore.dev>
References: <53935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53935#issuecomment-456089307
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
boot-after-install# 
boot-after-install# 
boot-after-install# Booting from Hard Disk...
boot-after-install# GRUB loading.
boot-after-install# Welcome to GRUB!
boot-after-install# 
(600.00 seconds)
(600.00 seconds)
error: timed out waiting for the VM to connect
```

Either grub hung, or getting to there took 600s. So yeah, there could be something else going on as *another different test* had a similar failure. Maybe it's related to the serial backdoor failure, probably isn't.
