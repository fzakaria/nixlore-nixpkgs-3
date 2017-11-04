From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freetds: 0.91 -> 1.00.70
Date: Sat, 04 Nov 2017 03:54:50 +0000
Message-ID: <31224.c341869648@nixpkgs.nixlore.dev>
In-Reply-To: <31224@nixpkgs.nixlore.dev>
References: <31224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31224#issuecomment-341869648
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So this works now with ~~2~~ 1 caveat~~s~~:

a) ~~We need a commit on master to make php work again~~
b) calligra2 breaks, but it is deprecated (based on kde4) and we already carry calligra3 (based on kf5)
