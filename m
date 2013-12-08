From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: enhancement issue : Can spidermonkey 185 be with these flags
Date: Sun, 08 Dec 2013 16:39:50 +0000
Message-ID: <1284.c30085196@nixpkgs.nixlore.dev>
In-Reply-To: <1284@nixpkgs.nixlore.dev>
References: <1284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1284#issuecomment-30085196
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SpiderMonkey 185 should compile fine with the version of NSPR packaged in Nix.

For newer versions of SpiderMonkey, such as 17, and 24, I will recommend building against the version of NSPR which is in the sources of mozilla-central (unless there is a recent release of NSPR) if it is not part of the tarball provided.
