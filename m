From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix haskell-ng on darwin
Date: Tue, 13 Jan 2015 21:35:44 +0000
Message-ID: <5746.c69824826@nixpkgs.nixlore.dev>
In-Reply-To: <5746@nixpkgs.nixlore.dev>
References: <5746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5746#issuecomment-69824826
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting. This feels a little crazy, but apparently that's how it is. Thanks for the build log! I've added the `--with-gcc` flag in commit 67312f83ad8171579e25772e577c81b3fb8abdb9. I used a slightly different syntax to avoid triggering an all-out rebuild on Linux.
