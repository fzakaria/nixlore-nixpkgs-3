From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecl: Use boehmgc
Date: Mon, 23 Apr 2018 22:34:05 +0000
Message-ID: <39391.c383744240@nixpkgs.nixlore.dev>
In-Reply-To: <39391@nixpkgs.nixlore.dev>
References: <39391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39391#issuecomment-383744240
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I'd guess that a dedicated gc is probably better than one maintained by the `ecl` developers.

I'd guess the other way round — a GC that is allowed to make some sanity assumptions should work better than the generic GC for C programs that are not exactly friendly to that idea.
