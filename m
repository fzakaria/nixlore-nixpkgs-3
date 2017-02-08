From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: iwlwifi regression: wifi dies after some uptime
Date: Wed, 08 Feb 2017 00:47:12 +0000
Message-ID: <22365.c278193545@nixpkgs.nixlore.dev>
In-Reply-To: <22365@nixpkgs.nixlore.dev>
References: <22365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22365#issuecomment-278193545
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated our non-free linux firmware in 01cf43a3899443736b9f35ed7d45f781d2b58e4f a few days ago. This included a bump of the firmware for your devices (https://github.com/fpletz/linux-firmware/commit/350a1921e5b84df015283a49120efa43c20a9545) which could maybe help?
