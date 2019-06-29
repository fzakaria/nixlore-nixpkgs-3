From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: macOS Catalina 10.15 Beta
Date: Sat, 29 Jun 2019 11:13:05 +0000
Message-ID: <63918.c506949268@nixpkgs.nixlore.dev>
In-Reply-To: <63918@nixpkgs.nixlore.dev>
References: <63918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63918#issuecomment-506949268
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, ok, after a reboot `/` is now mounted read-only. Had to remount it rw to remove all the trash I left there.

In any case, having `/nix` on the root partition is not longer an option because a) Read-only by default; b) Not enough space anyway.
