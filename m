From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sane backends: libusb libraries are not visible
Date: Mon, 09 Feb 2015 20:15:57 +0000
Message-ID: <6223.c73581586@nixpkgs.nixlore.dev>
In-Reply-To: <6223@nixpkgs.nixlore.dev>
References: <6223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6223#issuecomment-73581586
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked the package provides libusb.so, usb.h, libusb.pc, etc. I suspect you attempt to use it in a wrong way - e.g. the fact that something is in your nix store doesn't make it automatically visible (that's intentional). _How_ are you searching for it?
