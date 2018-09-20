From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_rpi: add support for 64-bit Raspberry Pi 3
Date: Thu, 20 Sep 2018 15:01:04 +0000
Message-ID: <46653.c423216562@nixpkgs.nixlore.dev>
In-Reply-To: <46653@nixpkgs.nixlore.dev>
References: <46653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46653#issuecomment-423216562
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I didn't know they support this configuration.

@lopsided98 How about writing the DTB conditionals like this though: https://github.com/dezgeg/nixpkgs/commit/f3ac96a33d57cf96ee2d7ff6fc6e47a072b32e61? Can you runtime-test that one? At least it builds for me (after rebasing on top of the latest `linux-rpi` update I did so that it doesn't fail on `bcm2710-rpi-cm3.dtb`).
