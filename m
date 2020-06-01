From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xawtv: 3.106 -> 3.107
Date: Mon, 01 Jun 2020 17:16:30 +0000
Message-ID: <89052.c636995632@nixpkgs.nixlore.dev>
In-Reply-To: <89052@nixpkgs.nixlore.dev>
References: <89052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89052#issuecomment-636995632
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it runs on Ubuntu 18.04, though can't fully test b/c I don't the proper hardware.

```bash
[nix-shell:~/.cache/nixpkgs-review/pr-89052]$ xawtv
This is xawtv-3.107, running on Linux/x86_64 (4.15.0-91-generic)
Warning: locale not supported by C library, locale unchanged
vid-open-auto: failed to open a capture device
vid-open: could not find a suitable videodev
no video grabber device available
```
