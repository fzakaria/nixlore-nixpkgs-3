From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libressl: 2.9.0 -> 2.9.1
Date: Tue, 07 May 2019 21:30:55 +0000
Message-ID: <60925.c490262774@nixpkgs.nixlore.dev>
In-Reply-To: <60925@nixpkgs.nixlore.dev>
References: <60925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60925#issuecomment-490262774
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, from some research, `clock_gettime` should be defined in macOS since 10.12's SDK, so this is probably some fluke in the build expression that we're missing.

So I think we need a Darwin(R) Expert(TM) to help debug this case.
