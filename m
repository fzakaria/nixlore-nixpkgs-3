From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 support
Date: Thu, 18 Mar 2021 09:22:36 +0000
Message-ID: <63720.c801765510@nixpkgs.nixlore.dev>
In-Reply-To: <63720@nixpkgs.nixlore.dev>
References: <63720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63720#issuecomment-801765510
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just bisected the wifi problem. Wifi doesn't work on the rpi4 since this commit: https://github.com/NixOS/nixpkgs/commit/d7c4ca2de61c27ccc

It updates the nonfree firmware...
