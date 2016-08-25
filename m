From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support AMD Radeon RX 480 Polaris
Date: Thu, 25 Aug 2016 20:18:08 +0000
Message-ID: <17991.c242523458@nixpkgs.nixlore.dev>
In-Reply-To: <17991@nixpkgs.nixlore.dev>
References: <17991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17991#issuecomment-242523458
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LLVM 3.9 seems planned to be released within days; switching mesa might be easy, if it "just works", even in time for 16.09.

Why should one put `"modesetting"` among the drivers? Just for a fallback if it goes wrong?
