From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Added libpciaccess to steam-rt for a few games.
Date: Mon, 10 Apr 2017 11:11:37 +0000
Message-ID: <24792.r31813472@nixpkgs.nixlore.dev>
In-Reply-To: <24792@nixpkgs.nixlore.dev>
References: <24792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24792#pullrequestreview-31813472
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please rename commit -- you don't add `libpciaccess` to `steam-runtime` but to `steam-chrootenv`. With our guidelines this becomes: `steam: move libpciaccess as non-runtime dependencies`.
