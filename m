From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redis: Try to fix cross-compilation
Date: Thu, 29 Aug 2019 18:02:05 +0000
Message-ID: <67694.c526296902@nixpkgs.nixlore.dev>
In-Reply-To: <67694@nixpkgs.nixlore.dev>
References: <67694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67694#issuecomment-526296902
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually that's aarch64-linux -> aarch64-linux cross compilation. That's not as important as x86_64-linux -> aarch64-linux compilation, which looks like it works:

https://github.com/NixOS/nixpkgs/pull/67694/checks?check_run_id=207052152
