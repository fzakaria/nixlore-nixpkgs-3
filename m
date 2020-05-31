From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd: build with cryptsetup support, add cryptsetup generators
Date: Sun, 31 May 2020 15:01:40 +0000
Message-ID: <66856.c636482931@nixpkgs.nixlore.dev>
In-Reply-To: <66856@nixpkgs.nixlore.dev>
References: <66856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66856#issuecomment-636482931
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I rebased it, will push after some testing and so on.

@ajs124 any update on your testing? I haven't seen any new pushes on https://github.com/NixOS/nixpkgs/pull/88565

We could probably also split out the whole lvm refactor bits from this PR, but then I'd need to teach the old derivation to use udev optionally, and I really like some of the cleanups inside this PR.
