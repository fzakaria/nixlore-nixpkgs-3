From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim_configurable starts XQuartz on startup on darwin
Date: Sat, 01 Sep 2018 12:20:42 +0000
Message-ID: <45883.c417856033@nixpkgs.nixlore.dev>
In-Reply-To: <45883@nixpkgs.nixlore.dev>
References: <45883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45883#issuecomment-417856033
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I added X11 support to `vim_configurable` for +clientserver. But I'd expect only `gvim` to start XQuartz.
