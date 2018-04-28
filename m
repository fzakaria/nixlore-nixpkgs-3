From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 18.03 minimal fails fresh install (systemd-boot-builder)
Date: Sat, 28 Apr 2018 00:01:38 +0000
Message-ID: <38477.c385122160@nixpkgs.nixlore.dev>
In-Reply-To: <38477@nixpkgs.nixlore.dev>
References: <38477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38477#issuecomment-385122160
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

4 days ago, it shouldn't have been closed; github doesn't know about nixos channels.

The current iso image on nixos.org is made from commit `b50443b5c4a`, which is after `e932b5be26`, and [includes the fix](https://github.com/NixOS/nixpkgs-channels/commit/e932b5be269f6264860ae7004de66a85f42fe3a7).

Simply put, the 18.03 iso *do contain the needed fix for this specific issue*. The iso image on the website was updated somewhere between ~24h ago (when the channel advanced) and a couple hours ago when I checked whether the iso image changed. I have also, just in case, verified that it does not reproduce the fixed issue.

I'm using this post to add this note:

> **If you have a fresh image from nixos.org and it fails with this issue or a similar one, please open an issue and/or [contact the community](https://nixos.org/nixos/support.html).**
>
> This specific issue *should be fixed*.
