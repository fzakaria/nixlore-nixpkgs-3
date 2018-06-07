From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: trash-cli cannot find libc.so outside nix-shell
Date: Thu, 07 Jun 2018 17:19:06 +0000
Message-ID: <41637.c395498867@nixpkgs.nixlore.dev>
In-Reply-To: <41637@nixpkgs.nixlore.dev>
References: <41637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41637#issuecomment-395498867
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverted https://github.com/NixOS/nixpkgs/commit/c923e938a3de8738ac881bd8762a18961aadc796 so hopefully it's fixed.

I was trying to get trash-cli to work on my mac - but for some reason python's find_library is broken and it requires that patch.
