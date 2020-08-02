From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: Jami desktop client
Date: Sun, 02 Aug 2020 17:11:25 +0000
Message-ID: <83411.c667700171@nixpkgs.nixlore.dev>
In-Reply-To: <83411@nixpkgs.nixlore.dev>
References: <83411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83411#issuecomment-667700171
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jluttine I've been putting effort into this and I have managed to build `jami-daemon` today. But this required some upstream patches, and other patches to Nixpkgs. So as a start, I need review for: https://github.com/NixOS/nixpkgs/pull/94560 & https://github.com/NixOS/nixpkgs/pull/94460

Once I'll get these two PRs merged on Nixpkgs and I'll get https://github.com/savoirfairelinux/opendht/pull/510 merged, everything should be ready to open a PR for `jami-daemon`.
