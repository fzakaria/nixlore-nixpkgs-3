From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sunpy: 1.0.2 -> 1.0.6
Date: Sun, 24 Nov 2019 18:19:57 +0000
Message-ID: <74019.c557913965@nixpkgs.nixlore.dev>
In-Reply-To: <74019@nixpkgs.nixlore.dev>
References: <74019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74019#issuecomment-557913965
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect the darwin failure might just be platform differences - errors being reported differently. See https://bugs.python.org/issue35216

Probably best to disable that test on non-linux.
