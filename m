From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] Add (optional) license white/blacklisting
Date: Wed, 21 Jan 2015 21:19:15 +0000
Message-ID: <5892.c70923770@nixpkgs.nixlore.dev>
In-Reply-To: <5892@nixpkgs.nixlore.dev>
References: <5892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5892#issuecomment-70923770
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Behavior I'd expect:
- `allowUnfree*` behavior is unchanged
- `whitelistedLicenses` enables licenses and overrides `allowUnfree*`, e.g. allow the Oracle one
- `blacklistedLicense` disables licenses even if they're free, e.g. GPLv3
