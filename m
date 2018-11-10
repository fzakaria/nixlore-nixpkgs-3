From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Backport documentation comment changes to release-18.09
Date: Sat, 10 Nov 2018 02:18:23 +0000
Message-ID: <49387.c437550614@nixpkgs.nixlore.dev>
In-Reply-To: <49387@nixpkgs.nixlore.dev>
References: <49387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49387#issuecomment-437550614
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No actions required, it's not the hugest deal, but when backporting changes, [it is preferred to use `git cherry-pick -x`](https://nixos.org/nixpkgs/manual/#submitting-changes-stable-release-branches). (editing (`-e`) is a suggestion, but `-x` is a requirement.)

Thanks for the contribution!
