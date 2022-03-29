From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd-initrd: key sharing for encryption services
Date: Tue, 29 Mar 2022 20:19:55 +0000
Message-ID: <32279.c1082335746@nixpkgs.nixlore.dev>
In-Reply-To: <32279@nixpkgs.nixlore.dev>
References: <32279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32279#issuecomment-1082335746
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Never mind, this has managed to rear it's ugly head again.
Related: https://github.com/koverstreet/bcachefs/issues/374
It would appear that on bare-metal (non-usb) everything works fine, however on a nixos installation usb, I get this issue.
![20220329_150415](https://user-images.githubusercontent.com/93990818/160699886-5563d6f5-1476-4946-8a07-203cce0b5684.jpg)
