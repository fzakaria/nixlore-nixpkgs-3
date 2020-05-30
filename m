From: "ScarletHg" <ScarletHg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 support
Date: Sat, 30 May 2020 18:54:54 +0000
Message-ID: <63720.c636370490@nixpkgs.nixlore.dev>
In-Reply-To: <63720@nixpkgs.nixlore.dev>
References: <63720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63720#issuecomment-636370490
X-GitHub-Login: ScarletHg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We will need to update `raspberrypi-firmware` and a couple of other packages such as the Pi kernel to support the 8GB model before you can boot it.

I’d be grateful if you could try bumping the versions of those, test to confirm that it works without issue, and open PRs. ❤️
