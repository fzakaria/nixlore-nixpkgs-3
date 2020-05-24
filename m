From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support user-data in minimal ISO image (Was: Add cloud-init service to minimal ISO)
Date: Sun, 24 May 2020 16:47:49 +0000
Message-ID: <39076.c633258708@nixpkgs.nixlore.dev>
In-Reply-To: <39076@nixpkgs.nixlore.dev>
References: <39076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39076#issuecomment-633258708
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Other distros also recognized the cloud-init package and its dependencies is way too much bloat. There is [flamingo](https://github.com/tmrts/flamingo), meant to be a lightweight replacement for cloud-init in Atomic Host, but is somewhat abandoned.

There's also [clearlinux/micro-config](https://github.com/clearlinux/micro-config-drive), and https://github.com/coreos/coreos-cloudinit.

Some distros seem to be moving to https://github.com/coreos/ignition, which is also a (small) Go binary, but I'm not sure if this can be a replacement, and how well it'd integrate with NixOS.
