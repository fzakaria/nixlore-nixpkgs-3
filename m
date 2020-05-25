From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fontforge: CVE-2020-5395, CVE-2020-5496
Date: Mon, 25 May 2020 10:15:58 +0000
Message-ID: <88557.c633497903@nixpkgs.nixlore.dev>
In-Reply-To: <88557@nixpkgs.nixlore.dev>
References: <88557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88557#issuecomment-633497903
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed the https URL.

We use fetchurl, as we are building from the release tarball, not from source. I'm not satisfied with the situation but it's non-trivial to fix, as the release tarball contains more than just the sources. I'm working on a PR that fixes the issue and upgrades to `20200314`.
