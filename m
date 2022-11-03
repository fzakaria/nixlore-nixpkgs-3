From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lutris fails to find Vulkan or OpenGL libraries
Date: Thu, 03 Nov 2022 18:49:37 +0000
Message-ID: <69037.c1302533151@nixpkgs.nixlore.dev>
In-Reply-To: <69037@nixpkgs.nixlore.dev>
References: <69037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69037#issuecomment-1302533151
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is likely solved on 21.05 and onward, starting lutris on master results in:
```
2022-11-03 11:47:24,481: Starting Lutris 0.5.11
2022-11-03 11:47:24,619: Using NVIDIA drivers 515.76 for x86_64
2022-11-03 11:47:24,619: GPU: NVIDIA GeForce GTX 1070
2022-11-03 11:47:24,620: GPU: 10DE:1B81 10DE:119D (nvidia drivers)
2022-11-03 11:47:27,999: Startup complete
```
And `preferences` -> `Hardware Information` shows:
```
[Graphics]
Vendor:          NVIDIA Corporation
OpenGL Renderer: NVIDIA GeForce GTX 1070/PCIe/SSE2
OpenGL Version:  4.6.0 NVIDIA 515.76
OpenGL Core:     4.6.0 NVIDIA 515.76
OpenGL ES:       OpenGL ES 3.2 NVIDIA 515.76
Vulkan:          Supported
```
