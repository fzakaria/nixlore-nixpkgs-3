From: "lowfatcomputing" <lowfatcomputing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psoc-programmer: init at 2014-11-26
Date: Mon, 23 May 2016 20:23:15 +0000
Message-ID: <9566.c221084920@nixpkgs.nixlore.dev>
In-Reply-To: <9566@nixpkgs.nixlore.dev>
References: <9566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9566#issuecomment-221084920
X-GitHub-Login: lowfatcomputing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah... apologies for not responding sooner. I have a NixOS installation again, but I have abandoned work on `psoc-programmer` because `openocd` has support for PSoC4, and PSoC5 support is in the works. `openocd` will anyway be the way to go in the future, so there is less reason to continue developing psoc-programmer. Still good as example code though (for FX2LP programmer support, although most likely people are now using the kitprog programmer with the CY8CKIT-059 devkit since that became available).
