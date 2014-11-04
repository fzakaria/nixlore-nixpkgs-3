From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Live CD on USB stick doesn't work on Mac
Date: Tue, 04 Nov 2014 13:02:24 +0000
Message-ID: <4828.c61636118@nixpkgs.nixlore.dev>
In-Reply-To: <4828@nixpkgs.nixlore.dev>
References: <4828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4828#issuecomment-61636118
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quite apart from that, the image then doesn't work :grin:. Even though I named the USB stick NIXOS_ISO, it seemingly can't find it at boot and I need to tell it that root=/dev/sda1. Then it gets a little further but it still can't mount the squashimage :cry:.
