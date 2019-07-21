From: "spacekookie" <spacekookie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: by default use Rust's platforms
Date: Sun, 21 Jul 2019 10:39:19 +0000
Message-ID: <65215.r264530239@nixpkgs.nixlore.dev>
In-Reply-To: <65215@nixpkgs.nixlore.dev>
References: <65215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65215#pullrequestreview-264530239
X-GitHub-Login: spacekookie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This change should probably be fine. I'm wondering how many projects falsely advertise the platforms that they do support (because they haven't checked or they just don't know). In either case, I don't think there's anything we can do in `nixpkgs` to make that accuracy any greater.

Although I would argue that explicitly specifying supported platforms should be preferred, but obviously only if that information is going to be accurate

Reviewed-by: spacekookie <spacekookie@users.noreply.github.com>
