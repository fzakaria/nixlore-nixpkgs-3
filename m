From: "EpicEric" <EpicEric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: iosevka 34.9.2
Date: Sun, 27 Dec 2026 12:11:08 +0000
Message-ID: <607212.c8119991211@nixpkgs.nixlore.dev>
In-Reply-To: <607212@nixpkgs.nixlore.dev>
References: <607212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607212#issuecomment-8119991211
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks like an OOM process kill. I'm trying the `nix shell nixpkgs/master#iosevka` command on my machine, and it consumes a lot of RAM.
