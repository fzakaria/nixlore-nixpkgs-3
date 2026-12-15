From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxPackages_xanmod_latest.kernel: `mtime` is not preserved so `KBUILD_BUILD_TIMESTAMP` gets a default value of Jan 1, 1980
Date: Tue, 15 Dec 2026 01:32:22 +0000
Message-ID: <599982.c7720035335@nixpkgs.nixlore.dev>
In-Reply-To: <599982@nixpkgs.nixlore.dev>
References: <599982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599982#issuecomment-7720035335
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose I personally don't really care since I don't care about the value or results from `uname`, but it's definitely inconsistent from how the other kernel sets this variable. Couldn't an easy solution just be to download a tarball from GitLab, so the `mtime` is detected automatically? That's not much of a maintenance issue at all. Otherwise, not too invested, it's okay to close as WONTFIX.
