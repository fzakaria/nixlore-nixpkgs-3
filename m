From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libusb-compat: fix up the .so so it can find libusb1
Date: Thu, 19 Mar 2020 17:22:22 +0000
Message-ID: <82944.r377935568@nixpkgs.nixlore.dev>
In-Reply-To: <82944@nixpkgs.nixlore.dev>
References: <82944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82944#pullrequestreview-377935568
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

However this patch does make sense, I just tested with your `g15daemon` and both libusb-compat and libusb1 propagate through to the `RPATH`. I can't verify the functionality of `g15daemon` itself.

This has my go! I'd like to wait for @Infinisil's comments though.

Reviewed-by: lschuermann <lschuermann@users.noreply.github.com>
