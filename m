From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Hardened compiler flags by default
Date: Sat, 13 Aug 2016 19:37:44 +0000
Message-ID: <12895.c239637848@nixpkgs.nixlore.dev>
In-Reply-To: <12895@nixpkgs.nixlore.dev>
References: <12895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12895#issuecomment-239637848
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running locally, I saw in my journal:

```
Aug 13 15:34:29 NdNdNx pulseaudio[1259]: Failed to open module module-x11-publish.so: module-x11-publish.so: cannot open shared object file: No such file or directory
Aug 13 15:34:29 NdNdNx pulseaudio[1259]: Failed to open module "module-x11-publish".
```

Everything important seems to be working for me.
- UEFI
- encrypted root
- ext4
- i3

I'll try again soon with Gnome.
