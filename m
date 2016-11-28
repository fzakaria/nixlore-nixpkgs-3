From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: memtest fails with unetbootin
Date: Mon, 28 Nov 2016 16:35:13 +0000
Message-ID: <6630.c263320509@nixpkgs.nixlore.dev>
In-Reply-To: <6630@nixpkgs.nixlore.dev>
References: <6630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6630#issuecomment-263320509
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it's the same issue I'm having, it seems unrelated to unetbootin.

When I run memtest (either from usb or from grub), it starts giving errors once it arrives at 53%.
I tested on 3 different PC,s with 5 different ram sticks. 

When I run memtest86+ 5.01 (same version as nixos) from an arch install usb, all is fine.
