From: "aristaeus" <aristaeus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 20.03 Upgrade - qutebrowser and beets packages are broken
Date: Sat, 25 Apr 2020 08:22:36 +0000
Message-ID: <85980.c619341647@nixpkgs.nixlore.dev>
In-Reply-To: <85980@nixpkgs.nixlore.dev>
References: <85980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85980#issuecomment-619341647
X-GitHub-Login: aristaeus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both packages have a dependency which is broken. They're fixed on the unstable branch though. There's already a [PR backporting the fix for pythonPackages.stem](https://github.com/NixOS/nixpkgs/pull/85642) (the qutebrowser dependency), but I can't see anything for soco.
