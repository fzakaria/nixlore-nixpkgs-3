From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] zsh-history: init at unstable-2019-08-29
Date: Sat, 12 Oct 2019 20:10:29 +0000
Message-ID: <67670.c541357611@nixpkgs.nixlore.dev>
In-Reply-To: <67670@nixpkgs.nixlore.dev>
References: <67670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67670#issuecomment-541357611
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @worldofpeace looks like you found an bug that's triggered when generating the config file on first run.
> Sent a [patch](https://github.com/b4b4r07/history/pull/10) upstream, will update this branch once it's merged.

It's also acceptable to fetch the patch with `fetchpatch` from `https://patch-diff.githubusercontent.com/raw/b4b4r07/history/pull/10.patch`.
