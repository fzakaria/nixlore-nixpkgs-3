From: "ldesgoui" <ldesgoui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: shorten launch time marginally if an instance is already running
Date: Sun, 01 Jul 2018 15:47:39 +0000
Message-ID: <42839.c401615064@nixpkgs.nixlore.dev>
In-Reply-To: <42839@nixpkgs.nixlore.dev>
References: <42839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42839#issuecomment-401615064
X-GitHub-Login: ldesgoui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not pleased with how I measured, but I guess it's accurate enough:
without the optimization, a process takes ~1600ms to reach a page, and with it, it takes ~180ms
