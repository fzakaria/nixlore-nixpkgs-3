From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: add support for armv7l targets
Date: Fri, 15 Nov 2019 20:38:01 +0000
Message-ID: <72480.c554519265@nixpkgs.nixlore.dev>
In-Reply-To: <72480@nixpkgs.nixlore.dev>
References: <72480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72480#issuecomment-554519265
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for not responding, but I can submit my own version of the PR if you want. I see that you integrated most of it already, but I noticed a couple of things still missing (in `.cargo/config` and bootstrapping hashes).

Also, we put our mapping functions inside different attrsets (`rust` for me vs. `rustPlatform` for you). This doesn't much functional difference, but it might be good to get the opinion of a Rust maintainer about where it belongs.
