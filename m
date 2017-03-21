From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] munin: 2.0.30 -> 2.0.33; for CVE-2017-6188
Date: Tue, 21 Mar 2017 22:43:52 +0000
Message-ID: <24182.c288242590@nixpkgs.nixlore.dev>
In-Reply-To: <24182@nixpkgs.nixlore.dev>
References: <24182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24182#issuecomment-288242590
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar I think `munin` test in `nixos/tests/munix.nix` fails (without the upgrade) on `master` and in `release-16.09`… Any comments on how to check that the update doesn't break anything?
