From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sddm: use tmpfiles.d to wipe QML cache
Date: Sun, 15 Jul 2018 03:43:09 +0000
Message-ID: <43243.c405065106@nixpkgs.nixlore.dev>
In-Reply-To: <43243@nixpkgs.nixlore.dev>
References: <43243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43243#issuecomment-405065106
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> At one time it did work; do we know why it stopped working?

I cannot confirm that the original fix ever worked for me. I remember having the issue and trying out a few different things, only having things work when I manually blew away the cache, then running a version of unstable with your commit but still seeing the problem on the next upgrade.

Manually blowing away the cache directory worked every time though.
