From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notmuch: build with gmime2 for now
Date: Mon, 23 Apr 2018 07:47:49 +0000
Message-ID: <39146.c383485103@nixpkgs.nixlore.dev>
In-Reply-To: <39146@nixpkgs.nixlore.dev>
References: <39146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39146#issuecomment-383485103
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxij looks like something between [`6fa31b..355d39`](https://hydra.nixos.org/build/73074312) fixed notmuch tests - most likely the gpgme version bump in f76c8427063db7e4d67c95eb8b03cf71949e4fd6.

So no reason to try to build with gmime2 anymore.
