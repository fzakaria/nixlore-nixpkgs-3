From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: update ARM bootstrap tarballs
Date: Tue, 25 Feb 2020 20:55:02 +0000
Message-ID: <79793.c591064290@nixpkgs.nixlore.dev>
In-Reply-To: <79793@nixpkgs.nixlore.dev>
References: <79793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79793#issuecomment-591064290
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, I have tested building armv6l stdenv on an armv7l machine (using https://github.com/lopsided98/nixpkgs/commit/001be94c649a75decde8733da4d1289d85072898, which is how I normally build for armv6l).

I have not tested armv5tel, but this PR can't make it any more broken than it currently is.
