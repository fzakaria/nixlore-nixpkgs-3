From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stack overflow caused by `nixpkgs/.git/` directory
Date: Tue, 28 Jun 2016 16:03:05 +0000
Message-ID: <16570.c229096673@nixpkgs.nixlore.dev>
In-Reply-To: <16570@nixpkgs.nixlore.dev>
References: <16570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16570#issuecomment-229096673
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you able to reproduce the behavior from a fresh clone?

a fresh clone doesn't show the problem. This is indeed the workaround I found. Still,
- why is nixos-rebuild impacted by the `.git` internal subdirectory?
- how can I debug what's wrong in my `.git` directory?
