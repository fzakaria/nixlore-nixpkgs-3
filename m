From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vde2: build with `--disable-python` by default
Date: Mon, 26 Aug 2019 03:00:52 +0000
Message-ID: <67452.c524697793@nixpkgs.nixlore.dev>
In-Reply-To: <67452@nixpkgs.nixlore.dev>
References: <67452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67452#issuecomment-524697793
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`withPython` might better stand the test of time (doesn't have to be changed once they upgrade to python3).

Is it normal that the version number doesn't match the url 2.3.1 vs 2.3.2 ? 
`"mirror://sourceforge/vde/vde2/2.3.1/${name}.tar.gz`
I am fond of the pname/version distinction so that might be a complementary change.
