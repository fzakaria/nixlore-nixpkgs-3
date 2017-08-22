From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc: Use `configurePlatforms` to control --build, --host, and --target
Date: Tue, 22 Aug 2017 05:13:50 +0000
Message-ID: <28391.c323921119@nixpkgs.nixlore.dev>
In-Reply-To: <28391@nixpkgs.nixlore.dev>
References: <28391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28391#issuecomment-323921119
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like it failed: https://gist.github.com/dezgeg/8d155569d7be06a846a734e8fb7123e9. Mysterious indeed...

* Raspberry Pi 1 is `armv6l-linux` (also GCC builds take like 2 days, wouldn't recommend that experience).
* Raspberry Pi 2 is `armv7l-linux`.
* Raspberry Pi 3 can be either `aarch64-linux` or `armv7l-linux`. Though unfortunately the patches for booting the mainline kernel in ARMv7 mode aren't in a released kernel yet, I think. Have to check that.
