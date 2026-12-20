From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-26.11] pcre2: 10.49 -> 10.50
Date: Sun, 20 Dec 2026 21:38:39 +0000
Message-ID: <604751.r6432659609@nixpkgs.nixlore.dev>
In-Reply-To: <604751@nixpkgs.nixlore.dev>
References: <604751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604751#pullrequestreview-6432659609
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

linux stdenvs build, first pcre2 in darwin stdenv builds, the revdeps we tested on unstable were fine so this is probably fine. hard to know how to test these stdenv rebuilds…

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
