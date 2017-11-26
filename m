From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirt: Can't migrate a VM to NixOS
Date: Sun, 26 Nov 2017 22:13:36 +0000
Message-ID: <32086.c347042848@nixpkgs.nixlore.dev>
In-Reply-To: <32086@nixpkgs.nixlore.dev>
References: <32086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32086#issuecomment-347042848
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, looks like that the specific path `/usr/bin/kvm-spice` is something that's part of my VM.

In my case, `/etc/libvirt/qemu/MSEdge.xml` contains:
```
...
<emulator>/usr/bin/kvm-spice</emulator>
...
```
