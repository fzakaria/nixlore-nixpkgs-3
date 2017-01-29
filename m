From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: create a fetchpypi function thats using blake2b for the crypto hash (python)
Date: Sun, 29 Jan 2017 10:29:14 +0000
Message-ID: <21637.c275905519@nixpkgs.nixlore.dev>
In-Reply-To: <21637@nixpkgs.nixlore.dev>
References: <21637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21637#issuecomment-275905519
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is what I've been using to download python packages from a custom index https://gist.github.com/LnL7/e87c76d1bf4217dcdc8226bcec1e71c1.
Removing `--no-binary :all:` would make this use wheels by default.
