From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: supplicant service fails to start on resume from suspend
Date: Fri, 30 Sep 2016 12:40:14 +0000
Message-ID: <19029.c250734275@nixpkgs.nixlore.dev>
In-Reply-To: <19029@nixpkgs.nixlore.dev>
References: <19029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19029#issuecomment-250734275
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, just apply your patch, thanks for asking.

Systemd never stops amazing me, here I don't understand why a "wantedBy xyz.device" in the supplicant.service works, but a "wants supplicant.service" in the xyz.device (as specified in the udev rule) does not. I might be missing somethings, but I'm glad you found a way to fix the issue. Thanks!
