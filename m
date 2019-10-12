From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] RFC: hostapd: extend module to allow multiple APs.
Date: Sat, 12 Oct 2019 10:47:11 +0000
Message-ID: <49171.c541313062@nixpkgs.nixlore.dev>
In-Reply-To: <49171@nixpkgs.nixlore.dev>
References: <49171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49171#issuecomment-541313062
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@qolii the usage of `types.string` was fixed in master in 478e7184f88db1364cc75107036f7c4decc0cc41.

I'd be more in favor of doing the refactoring inside this PR - we introduce a bunch of new options / changes, which we'd have to worry about deprecating later again.
