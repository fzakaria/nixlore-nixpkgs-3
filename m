From: "lionello" <lionello@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.apple_sdk: update to 10.13
Date: Mon, 17 Sep 2018 23:54:37 +0000
Message-ID: <46699.c422208288@nixpkgs.nixlore.dev>
In-Reply-To: <46699@nixpkgs.nixlore.dev>
References: <46699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46699#issuecomment-422208288
X-GitHub-Login: lionello
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was hoping that this patch would fix issues I'm having with `coreutils` by being able to build coreutils against libsystem ≥10.13, but it appears that it's still using the old 10.11.6. Any idea why?
