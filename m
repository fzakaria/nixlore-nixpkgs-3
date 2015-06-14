From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] findutils: disable test_canonicalize as it fails when user doesn't have permission to list all TMPDIR's parent directories
Date: Sun, 14 Jun 2015 19:06:52 +0000
Message-ID: <8324.c111864857@nixpkgs.nixlore.dev>
In-Reply-To: <8324@nixpkgs.nixlore.dev>
References: <8324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8324#issuecomment-111864857
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, please re-read it again. Along with the title. I am _not_ trying to use a `noexec` `TMPDIR`. The patch is there so that people with `TMPDIR`s in home don't run into permissions problems from the fact that they may not have permission to list `/home`.

I am fully aware that trying to use a `noexec` `TMPDIR` is unlikely to ever work.
