From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "xterm: Enable DEC Locator Mode"
Date: Sun, 24 Jul 2016 16:50:28 +0000
Message-ID: <17234.c234788001@nixpkgs.nixlore.dev>
In-Reply-To: <17234@nixpkgs.nixlore.dev>
References: <17234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17234#issuecomment-234788001
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As said in https://github.com/NixOS/nixpkgs/issues/17170#issuecomment-234787894 it seems that xterm is really the issue... I hate this switching back-and-forth ... some time I think its neovim, some time I think it is xterm... I doupt that it is vim, but who knows?

So making this configurable is really a nice idea for the first step. I'd vote for _dis_abling it by default, as it breaks (or seems to break) vim and neovim workflow... which I consider critical.
