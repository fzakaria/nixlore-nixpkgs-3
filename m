From: "johnchildren" <johnchildren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Oni (react based IDE)
Date: Fri, 21 Sep 2018 16:07:06 +0000
Message-ID: <38231.c423587763@nixpkgs.nixlore.dev>
In-Reply-To: <38231@nixpkgs.nixlore.dev>
References: <38231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38231#issuecomment-423587763
X-GitHub-Login: johnchildren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice work! I can't get that derivation to work unfortunately, though it seems to fix the bug in yarn2nix at least.

Is it possible you are just missing some run time dependencies?

I'd try including some of these (assuming linux): https://github.com/onivim/oni/wiki/Development#linux
