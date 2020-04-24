From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dfu-programmer is broken
Date: Fri, 24 Apr 2020 22:43:05 +0000
Message-ID: <83374.c619268634@nixpkgs.nixlore.dev>
In-Reply-To: <83374@nixpkgs.nixlore.dev>
References: <83374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83374#issuecomment-619268634
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli Yep. I wonder whether we should make the package [use libusb1](https://github.com/mmilata/nixpkgs/commit/39cb19039fbae31657a1cb72f34626fe6f676949)? Since I don't have the HW to test this it's probably better left in the known-working state ...
