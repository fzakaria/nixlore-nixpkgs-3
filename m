From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Add erlang modules
Date: Sat, 12 Dec 2015 15:55:01 +0000
Message-ID: <11651.c164163460@nixpkgs.nixlore.dev>
In-Reply-To: <11651@nixpkgs.nixlore.dev>
References: <11651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11651#issuecomment-164163460
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you building with `chroot` isolation enabled? If your build succeeds in a `chroot` environment, then it's almost certainly going to succeed on Hydra as well.
