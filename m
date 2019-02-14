From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: Add support for the Hypervisor framework on Darwin
Date: Thu, 14 Feb 2019 21:31:19 +0000
Message-ID: <55668.c463805701@nixpkgs.nixlore.dev>
In-Reply-To: <55668@nixpkgs.nixlore.dev>
References: <55668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55668#issuecomment-463805701
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Working as expected.

```
qemu-system-x86_64 -M accel=hvf -cdrom nixos-minimal-18.09.1922.97e0d53d669-x86_64-linux.iso -boot d -net nic -net user -smp 4 -m 2048 -rtc base=localtime
```
