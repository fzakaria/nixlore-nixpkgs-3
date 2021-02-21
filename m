From: "mdevlamynck" <mdevlamynck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add an option to set GRUB keyboard layout
Date: Sun, 21 Feb 2021 17:22:10 +0000
Message-ID: <41247.c782892382@nixpkgs.nixlore.dev>
In-Reply-To: <41247@nixpkgs.nixlore.dev>
References: <41247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41247#issuecomment-782892382
X-GitHub-Login: mdevlamynck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently only the terminal input `at_keyboard` module supports customized keyboard layouts. So it won't work for a lot of people. With my desktop and my usb keyboard I can't get it to work with my custom layout. This feature is probably too brittle in upstream grub to be properly integrated in NixOS.
