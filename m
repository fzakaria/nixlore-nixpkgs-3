From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osu-lazer: add Darwin app bundle support
Date: Thu, 31 Dec 2026 17:59:51 +0000
Message-ID: <521962.c8261634214@nixpkgs.nixlore.dev>
In-Reply-To: <521962@nixpkgs.nixlore.dev>
References: <521962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521962#issuecomment-8261634214
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! I recently independently wrote [my own darwin support for osu today](https://github.com/andre4ik3/nixpkgs/commit/f25d83b2c1b526dfc908c4f31d8b7bb9d74a9d89), and I was about to file a PR but I decided to check and I found this PR! It seems we have mostly arrived at the same solution, though my only suggestion I have in my version that you don't have in yours is using `desktopToDarwinBundle` to avoid needing to manually generate the bundle? Because right now you manually generate the `Info.plist` which is quite ugly in my opinion
