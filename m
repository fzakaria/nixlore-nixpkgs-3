From: "NorfairKing" <NorfairKing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Brscan4 scanimage segfault
Date: Thu, 09 Apr 2020 15:05:35 +0000
Message-ID: <84819.c611578760@nixpkgs.nixlore.dev>
In-Reply-To: <84819@nixpkgs.nixlore.dev>
References: <84819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84819#issuecomment-611578760
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it possible you're attempting to use a usb connected scanner?

I'm not, but I do have a webcam connected via usb...
I only want my scanner to work via my local network because it's only connected via wifi.

> One first step would be to run scanimage with LD_LIBRARY_PATH=/nix/store/path/to/libusb2/lib:$LD_LIBRARY_PATH scanimage -L and see if it helps.

I'll try that real quick.
