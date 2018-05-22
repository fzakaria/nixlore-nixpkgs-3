From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim_configurable: restore ability to override python for modules
Date: Tue, 22 May 2018 20:46:27 +0000
Message-ID: <40920.c391134965@nixpkgs.nixlore.dev>
In-Reply-To: <40920@nixpkgs.nixlore.dev>
References: <40920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40920#issuecomment-391134965
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There might be user who don't want the python passed to during build time and instead use the python set by virtualenv/nix-shell.

Yeah, I'm not sure if creating the wrapper unconditionally is a good idea. Creating a wrapper yourself is pretty straightforward, while disabling it would be pretty tricky.
