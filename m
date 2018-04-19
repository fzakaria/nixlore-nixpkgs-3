From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broadcom STA driver scan always returns 0 wireless networks
Date: Thu, 19 Apr 2018 17:59:01 +0000
Message-ID: <39151.c382826818@nixpkgs.nixlore.dev>
In-Reply-To: <39151@nixpkgs.nixlore.dev>
References: <39151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39151#issuecomment-382826818
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very curious.  I don't have a lot to offer in terms of resolving it but this reminds me of some behavior I encountered long ago trying to get my wireless working with Linux:

At least on the hardware I had, a "soft" reboot from Windows to Linux would preserve the firmware written by the Windows driver-- which if you, from Linux after such a soft reboot, dumped to a file you  could use to make the Linux driver work.

While you are only on Linux, perhaps a similar phenomenon could be at play here? Does performing a hard reboot change behavior regarding using broadcom_sta? (idea being that perhaps the b43 drivers' firmware persisted or something?)

Just a thought and apologies if I got my details wrong, it was quite a long time ago xD.
