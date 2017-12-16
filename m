From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hide boot messages when plymouth is enabled
Date: Sat, 16 Dec 2017 16:09:18 +0000
Message-ID: <32556.c352192677@nixpkgs.nixlore.dev>
In-Reply-To: <32556@nixpkgs.nixlore.dev>
References: <32556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32556#issuecomment-352192677
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And to fix
> tty login prompt for a moment -> display manager

We need to provide systemd units for each display manager. See https://wiki.archlinux.org/index.php/plymouth#Smooth_transition
