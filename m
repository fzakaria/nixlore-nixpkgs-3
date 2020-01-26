From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lzbench: 20170208 -> 1.8
Date: Sun, 26 Jan 2020 21:04:15 +0000
Message-ID: <78573.c578542957@nixpkgs.nixlore.dev>
In-Reply-To: <78573@nixpkgs.nixlore.dev>
References: <78573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78573#issuecomment-578542957
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

<strike>Currently building on a Debian machine I get a segfault when compiling dynamically. Build statically it works.</strike>

The static version of glibc was previously in `buildInputs`, removing that fixes the problem.
