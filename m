From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.pillow: 6.2.1 -> 7.1.2
Date: Mon, 18 May 2020 01:22:01 +0000
Message-ID: <77714.c629896372@nixpkgs.nixlore.dev>
In-Reply-To: <77714@nixpkgs.nixlore.dev>
References: <77714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77714#issuecomment-629896372
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Initial results look promising!

I went through the results, and many of them failed due to tensorflow failing to build (OOM).
I am rebuilding the tensorflow packages individually and will do another `nixpkgs-review` once I'm ready to build the auxiliary packages.

In terms of pillow-based failures, I only noticed a couple packages that are locked to lower pillow versions.

I'll post my findings here once I finish a `nixpkgs-review` with the tensorflow packages included.
