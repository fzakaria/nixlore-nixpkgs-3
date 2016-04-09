From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] PINE64: Kernel init
Date: Sat, 09 Apr 2016 00:50:27 +0000
Message-ID: <14548.c207667789@nixpkgs.nixlore.dev>
In-Reply-To: <14548@nixpkgs.nixlore.dev>
References: <14548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14548#issuecomment-207667789
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So mainline kernel support for the Pine64 seems to already be in progress (and maybe even committed by now): http://lists.infradead.org/pipermail/linux-arm-kernel/2016-February/403866.html.

This kernel, on the other hand is based on 3.10, which according to kernel.org went out of support in end of 2015. On top of that, the documented minimum kernel requirement in systemd master seems to be 3.12: https://github.com/systemd/systemd/blob/master/README#L38

Not sure how much effort is worth to spend on this fork.
