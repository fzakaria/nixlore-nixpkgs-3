From: "fmthoma" <fmthoma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dmenu: Build fails on 17.09
Date: Sun, 29 Oct 2017 12:02:39 +0000
Message-ID: <30924.c340257227@nixpkgs.nixlore.dev>
In-Reply-To: <30924@nixpkgs.nixlore.dev>
References: <30924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30924#issuecomment-340257227
X-GitHub-Login: fmthoma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On a different notice: I would expect that `nix-build -A <package>` in a local nixpkgs clone would not apply my `packageOverrides`, but apparently it does?
