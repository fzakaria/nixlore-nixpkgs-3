From: "rubenmoor" <rubenmoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3blocks: 1.4 (NEW) (WIP)
Date: Thu, 06 Jul 2017 11:01:59 +0000
Message-ID: <11626.c313365257@nixpkgs.nixlore.dev>
In-Reply-To: <11626@nixpkgs.nixlore.dev>
References: <11626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11626#issuecomment-313365257
X-GitHub-Login: rubenmoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you point me to the right direction how to configure i3blocks? I can't get it to work and I suspect the `command` attribute in my config blocks of `~/.i3blocks.conf`, e.g.

```
[volume]
label=VOL
#label=♪
instance=Master
command=volume
#instance=PCM
interval=once
signal=10
```

Unfortunately I'm not fluent enough in the nix syntax to understand the package code itself. I'm aware that it somehow deals with the required scripts (in this case: alsaUtils).
