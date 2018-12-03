From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us: blank UI
Date: Mon, 03 Dec 2018 10:28:14 +0000
Message-ID: <47608.c443661491@nixpkgs.nixlore.dev>
In-Reply-To: <47608@nixpkgs.nixlore.dev>
References: <47608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47608#issuecomment-443661491
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli the difference between your output log and mine shows, that I have gnome desktop manager and you don't have it. Linux kernel and zoom version are same.

Can you try temporarily switch desktop manager to gnome and check if zoom works with gnome?
Also, try to clear `~/.zoom` and `~/.config/zoomus.conf` (with backups, obviously).
