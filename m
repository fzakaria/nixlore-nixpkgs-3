From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensc: use built-in PCSC provider on darwin
Date: Fri, 03 May 2019 16:24:49 +0000
Message-ID: <60852.c489156513@nixpkgs.nixlore.dev>
In-Reply-To: <60852@nixpkgs.nixlore.dev>
References: <60852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60852#issuecomment-489156513
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested with pcsclite on macOS. It established a connection to pcscd, but pcscd wasn't able to access my usb card reader. I assume this because macOS has exclusive access (`LIBUSB_ERROR_ACCESS`).
