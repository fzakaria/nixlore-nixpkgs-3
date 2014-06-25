From: "wavewave" <wavewave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: setup-hook.sh bug fix.
Date: Wed, 25 Jun 2014 10:03:33 +0000
Message-ID: <3053.c47082370@nixpkgs.nixlore.dev>
In-Reply-To: <3053@nixpkgs.nixlore.dev>
References: <3053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3053#issuecomment-47082370
X-GitHub-Login: wavewave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not know why the problem persists only on my machine yet. One of my system is on RHEL6 and I installed  nix on non-standard nix store location, so I've compiled every package and nix got some impurities on the way. Another system is Mac OS X machine, in which I just installed packages using official nix channels, so somebody who uses nix on OS X may easily reproduce the problem.
