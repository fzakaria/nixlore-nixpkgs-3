From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu: init at 482
Date: Mon, 18 May 2020 21:47:51 +0000
Message-ID: <84117.c630452489@nixpkgs.nixlore.dev>
In-Reply-To: <84117@nixpkgs.nixlore.dev>
References: <84117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84117#issuecomment-630452489
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A couple days ago I updated[ my personal version of Yuzu](https://github.com/JoshuaFern/nur-package-lab/blob/master/pkgs/misc/emulators/yuzu/default.nix) on the NUR, this was the most recent commit I could get building. Perhaps we should update the package to at least this commit?

Also, Yuzu has added multicore support to their Early Access version, it allows most games to run at full speed by utilizing your processor more efficiently. I'm not sure when this feature will trickle down to mainline but it's a huge advancement that makes the emulator much more usable. We should again update as soon as it's available.
