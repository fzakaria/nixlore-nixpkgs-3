From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [WIP] djvulibre: adopt
Date: Fri, 20 Sep 2019 16:42:29 +0000
Message-ID: <69046.c533627554@nixpkgs.nixlore.dev>
In-Reply-To: <69046@nixpkgs.nixlore.dev>
References: <69046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69046#issuecomment-533627554
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg

What to do in the case: `djvulibre` claim to fame - is the library. Package produces only set of binaries. I tried `lib` out, there is none. All dependencies work.
Should I further seek to produce library, maybe split tools & lib, should we go and force tools to use the NixOS lib.
Or maybe it does not worth this effort.
