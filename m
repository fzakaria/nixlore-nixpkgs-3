From: "zx2c4" <zx2c4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wireguard: 0.0.20170409 -> 0.0.20170421
Date: Sun, 23 Apr 2017 12:21:07 +0000
Message-ID: <25127.c296439476@nixpkgs.nixlore.dev>
In-Reply-To: <25127@nixpkgs.nixlore.dev>
References: <25127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25127#issuecomment-296439476
X-GitHub-Login: zx2c4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It fails now because you're building against 3.14.0. I ported to the latest stable release of each kernel, so 3.14.79, not 3.14.0. Can you fix your build system to use a modern 3.14? Or should we just not advertise that this package works on <3.18?
