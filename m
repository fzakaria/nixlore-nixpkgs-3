From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: 4.14.8 -> 4.14.9
Date: Fri, 29 Dec 2017 10:51:25 +0000
Message-ID: <33049.c354430522@nixpkgs.nixlore.dev>
In-Reply-To: <33049@nixpkgs.nixlore.dev>
References: <33049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33049#issuecomment-354430522
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke `spl`, `splUnstable` (and with that `zfs` and `zfsUnstable` and probably a few more out of tree kernel modules as well (some online sources indicate that the nvidia driver also broke with this update but I have not yet tested to build nvidia).

I'm inclined to revert this until the next minor release.
