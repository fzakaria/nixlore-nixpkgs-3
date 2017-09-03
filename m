From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install ignores command line flags depending on order
Date: Sun, 03 Sep 2017 12:30:51 +0000
Message-ID: <28913.c326802012@nixpkgs.nixlore.dev>
In-Reply-To: <28913@nixpkgs.nixlore.dev>
References: <28913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28913#issuecomment-326802012
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then maybe this should be explicitly documented, or even better the command would print what it's doing / how it interpreted the arguments.

Alternatively the error message could be improved to make it less confusing, such as echoing `installation not finished; cannot chroot into installation directory $mountDir; ensure that --chroot is the last argument`.
