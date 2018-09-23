From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: containers-restart_networking test fails
Date: Sun, 23 Sep 2018 11:12:50 +0000
Message-ID: <47210.c423808820@nixpkgs.nixlore.dev>
In-Reply-To: <47210@nixpkgs.nixlore.dev>
References: <47210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47210#issuecomment-423808820
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if we should just let `systemd-networkd` manage container networking. It is supposed to work pretty much out of the box with `systemd-nspawn` containers.
