From: "vrthra" <vrthra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "xterm: Enable DEC Locator Mode"
Date: Sun, 24 Jul 2016 15:11:18 +0000
Message-ID: <17234.c234782428@nixpkgs.nixlore.dev>
In-Reply-To: <17234@nixpkgs.nixlore.dev>
References: <17234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17234#issuecomment-234782428
X-GitHub-Login: vrthra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we make this an option? the dec locator mode in `Xterm` provides the mouse event functionality in libsixel enabled applications. Does any other application other than `nvim` trigger this?
