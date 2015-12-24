From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libvirt: fix including libpcap and add xen support
Date: Thu, 24 Dec 2015 14:59:54 +0000
Message-ID: <11924.c167121118@nixpkgs.nixlore.dev>
In-Reply-To: <11924@nixpkgs.nixlore.dev>
References: <11924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11924#issuecomment-167121118
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
checking for promoted mode_t type... libvirt-glib.c:16:20: fatal error: Python.h: No such file or directory
 #include <Python.h>
                    ^
compilation terminated.
```
