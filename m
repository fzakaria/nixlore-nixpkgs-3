From: "ierton" <ierton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Xfce
Date: Sat, 30 Mar 2013 11:46:36 +0000
Message-ID: <328.c15673317@nixpkgs.nixlore.dev>
In-Reply-To: <328@nixpkgs.nixlore.dev>
References: <328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328#issuecomment-15673317
X-GitHub-Login: ierton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've managed to do the system update, Xfce-4.10 works just as well as 4.8,
issues also the same:
- thunar doesn't automount usb devices, looks like volume management is
  broken
- reboot button in xfce session dialog doesn't reboot the system ('$ sudo
  reboot' does the job), same with poweroff. Sleep mode works fine.
- wallpaper dialog can't remember wallpapers I've added into it using '+'
  button

Probably, the most annoying is the first one. Hope I will have more time to
dig further into it.

Sergey

2013/3/14 Vladimír Čunát notifications@github.com

> Report any issues you encounter, please. Most components were only roughly
> tested by me as I only use a few daily (panel, session and notification
> daemon).
> 
> —
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/pull/328#issuecomment-14897079
> .
