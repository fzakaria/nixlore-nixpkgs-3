From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package 'fonttools' requires a different Python: 2.7.17 not in '>=3.6'
Date: Mon, 28 Oct 2019 14:27:48 +0000
Message-ID: <72164.c546971360@nixpkgs.nixlore.dev>
In-Reply-To: <72164@nixpkgs.nixlore.dev>
References: <72164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72164#issuecomment-546971360
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like an issue with `noto-fonts` trying to build it with Python 2.7.x. The code isn't entirely compatible with Python 3.x nevertheless.
