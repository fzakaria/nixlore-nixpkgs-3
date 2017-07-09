From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine: add missing dependency
Date: Sun, 09 Jul 2017 08:27:33 +0000
Message-ID: <27247.c313906556@nixpkgs.nixlore.dev>
In-Reply-To: <27247@nixpkgs.nixlore.dev>
References: <27247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27247#issuecomment-313906556
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj Just do the same as here: https://github.com/facebook/proxygen/issues/3. I.e., add the dependency on Linux, but nog for other platforms. It also doesn't exist on FreeBSD for example. Since wine does run on those platforms, there is other configure time logic, which should handle that.
