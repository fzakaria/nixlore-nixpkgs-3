From: "4z3" <4z3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups: mount private /tmp
Date: Wed, 10 May 2017 11:08:48 +0000
Message-ID: <25670.c300450004@nixpkgs.nixlore.dev>
In-Reply-To: <25670@nixpkgs.nixlore.dev>
References: <25670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25670#issuecomment-300450004
X-GitHub-Login: 4z3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, with `PrivateTmp` in place it's probably worth ditching `cfg.tempDir`. (The later doesn't seem to work anyway when set to something else than `/tmp`.)
