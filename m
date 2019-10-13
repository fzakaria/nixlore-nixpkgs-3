From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Switching to 19.09 produces unpredictable interface names
Date: Sun, 13 Oct 2019 16:33:52 +0000
Message-ID: <71082.c541433846@nixpkgs.nixlore.dev>
In-Reply-To: <71082@nixpkgs.nixlore.dev>
References: <71082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71082#issuecomment-541433846
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This may be caused by https://github.com/NixOS/nixpkgs/commit/1f03f6fc43a6f71b8204adf6cd02fb3685261add#diff-c1c886b16586c62e53e0d38c07f9bb6d. It's actually a fix for `networking.usePredictableInterfaceNames = true` (the default) not working properly, but may be surprising.
