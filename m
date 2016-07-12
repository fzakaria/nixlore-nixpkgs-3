From: "D01B0EB" <D01B0EB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libEGL.so.1: undefined reference to `wl_proxy_*`
Date: Tue, 12 Jul 2016 13:01:20 +0000
Message-ID: <16779.c232039901@nixpkgs.nixlore.dev>
In-Reply-To: <16779@nixpkgs.nixlore.dev>
References: <16779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16779#issuecomment-232039901
X-GitHub-Login: D01B0EB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use Intel also.

```
[    58.071] (II) intel(0): Using Kernel Mode Setting driver: i915, version 1.6.0 20150731
...
[    58.080] (--) intel(0): Integrated Graphics Chipset: Intel(R) GM45
```

The kernel I have not switched:

```
Linux nixos 4.3.6 #1-NixOS SMP Fri Feb 19 22:35:24 UTC 2016 x86_64 GNU/Linux
```

Temporary I have rebooted to nixos-16.03 back.
