From: "Couapy" <Couapy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting profile picture in gnome-control-center no longer works
Date: Mon, 14 Feb 2022 17:42:13 +0000
Message-ID: <85357.c1039369679@nixpkgs.nixlore.dev>
In-Reply-To: <85357@nixpkgs.nixlore.dev>
References: <85357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85357#issuecomment-1039369679
X-GitHub-Login: Couapy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi, someone knows how to solve this manually ? Thank's !

Okay, I just solve the problem by toggling this line : https://gitlab.freedesktop.org/accountsservice/accountsservice/-/blob/main/data/accounts-daemon.service.in#L28
