From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: don't assume /bin/sh is bash
Date: Mon, 03 Mar 2014 14:49:21 +0000
Message-ID: <1870.c36516405@nixpkgs.nixlore.dev>
In-Reply-To: <1870@nixpkgs.nixlore.dev>
References: <1870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1870#issuecomment-36516405
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Once #1434 is fixed we can probably fix this properly (by pointing to `$out/bin/sh` which will definitely be bash).
