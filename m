From: "Teteros" <Teteros@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When a local kernel build is needed, there needs to be a way to only build modules that are actually used.
Date: Thu, 04 Jun 2020 17:00:07 +0000
Message-ID: <17949.c638982239@nixpkgs.nixlore.dev>
In-Reply-To: <17949@nixpkgs.nixlore.dev>
References: <17949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17949#issuecomment-638982239
X-GitHub-Login: Teteros
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having an equivalent to what [modprobed-db](https://wiki.archlinux.org/index.php/Modprobed-db) does on Arch would save a lot of compile time so +1 to this.

Think as is you still have to figure out all modules you use by hand and pass them to `extraConfig` which is cumbersome and hard to maintain.
