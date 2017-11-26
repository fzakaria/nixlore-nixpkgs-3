From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirt: Can't migrate a VM to NixOS
Date: Sun, 26 Nov 2017 23:11:32 +0000
Message-ID: <32086.c347046843@nixpkgs.nixlore.dev>
In-Reply-To: <32086@nixpkgs.nixlore.dev>
References: <32086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32086#issuecomment-347046843
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does anybody know which nixpkg would provide me with kvm-spice?

Ah. It's just a symlink.

```
% ls -lah /usr/bin/kvm-spice 
lrwxrwxrwx 1 root root 3 Sep 20 16:02 /usr/bin/kvm-spice -> kvm*
```
