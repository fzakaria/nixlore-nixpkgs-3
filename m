From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Qt 5.8 and Plasma 5.9
Date: Sat, 04 Mar 2017 21:10:45 +0000
Message-ID: <23446.c284181124@nixpkgs.nixlore.dev>
In-Reply-To: <23446@nixpkgs.nixlore.dev>
References: <23446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23446#issuecomment-284181124
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor I added your mass-rebuild Qt patch to this branch. I tweaked it slightly because I missed some Darwin-specific fixes for Qt 5.8 when I updated.

The only way this will get tested is if Hydra builds it, so I'm sending it into staging now.
