From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runescape-launcher: init at 2.2.4, fixes #30582
Date: Sun, 05 Nov 2017 11:53:50 +0000
Message-ID: <31075.c341967500@nixpkgs.nixlore.dev>
In-Reply-To: <31075@nixpkgs.nixlore.dev>
References: <31075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31075#issuecomment-341967500
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's not correct -- you can still run the game if you use only libraries from nixpkgs. Not sure what else gets in your way besides graphics drivers (which should be from nixpkgs with my fix above). Try running the game with `strace -f -e trace=file` and see what libraries in `/usr` and `/lib` it uses.
