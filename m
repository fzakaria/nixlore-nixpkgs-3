From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake-checker: 0.2.15 -> 0.2.16
Date: Wed, 16 Dec 2026 13:18:00 +0000
Message-ID: <600530.c7772043493@nixpkgs.nixlore.dev>
In-Reply-To: <600530@nixpkgs.nixlore.dev>
References: <600530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600530#issuecomment-7772043493
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216131800.UKfI7iA5DgoHftZ4gfNI5vTjwftvOEAo4Xd_YIpDvwg@z>

I’m adding the “backport release-26.05” label back to this pull request. Normally, I would have given @Stunkymonkey more time to respond, but [we only have until 2026-12-31 to backport pull requests to NixOS 26.05](https://nixos.org/blog/announcements/2026/nixos-2611), and this needs to be backported to NixOS 26.05, or else NixOS 26.05’s `flake-checker` package will never tell users that the 26.05 branches have been deprecated.

@Stunkymonkey, I’m still want to learn why you removed the “backport release-26.05” label from this pull request. If there’s a reason why this pull request shouldn’t be backported to NixOS 26.05, then I would like to hear it.

EDIT: Oops, I accidentally chose “backport staging-26.05” instead of “backport release-26.05”, but I promptly removed it and selected the correct one.
