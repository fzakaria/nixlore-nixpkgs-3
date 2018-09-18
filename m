From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 18.09 Zero Hydra Failures
Date: Tue, 18 Sep 2018 03:02:32 +0000
Message-ID: <45960.c422238276@nixpkgs.nixlore.dev>
In-Reply-To: <45960@nixpkgs.nixlore.dev>
References: <45960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45960#issuecomment-422238276
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uh, on this day, aarch64 has fewer failures than darwin. Quite the reversal!

 * https://gist.github.com/samueldr/1f72153364a36d0e6c3cc71118514f15

Though, it looks like a good deal of the new failures [come from texlive](https://hydra.nixos.org/build/81053973).
