From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amarok: add last.fm support, bump version
Date: Sun, 14 Jun 2020 20:51:07 +0000
Message-ID: <88016.c643820480@nixpkgs.nixlore.dev>
In-Reply-To: <88016@nixpkgs.nixlore.dev>
References: <88016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88016#issuecomment-643820480
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kini Fetching from an unstable url like `https://patch-diff.githubusercontent.com/raw/lastfm/liblastfm/pull/36.patch` may be irreproducible, it will cause a hash mismatch if the PR is updated. Fetching with a specific commit hash like `https://github.com/lastfm/liblastfm/pull/37/commits/9c5d072b55f2863310e40291677e6397e9cbc3c2.diff` might work better.
