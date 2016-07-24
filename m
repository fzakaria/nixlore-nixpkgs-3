From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "xterm: Enable DEC Locator Mode"
Date: Sun, 24 Jul 2016 15:15:58 +0000
Message-ID: <17234.c234782713@nixpkgs.nixlore.dev>
In-Reply-To: <17234@nixpkgs.nixlore.dev>
References: <17234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17234#issuecomment-234782713
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vrthra This patch is just a proposal for solving the reported problem. I consider the problem with neovim, not with xterm, so... neovim should be fixed, of course.

I'm not sure whether we should revert this patch or wait for neovim to be fixed. My solution was to switch back to plain `vim` and no longer using neovim.
