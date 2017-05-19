From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc wrapper does not wrap gcc-ranlib, gcc-ar
Date: Fri, 19 May 2017 15:19:56 +0000
Message-ID: <25795.c302731977@nixpkgs.nixlore.dev>
In-Reply-To: <25795@nixpkgs.nixlore.dev>
References: <25795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25795#issuecomment-302731977
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out that the gcc-ranlib and gcc-ar executables in gcc-unwrapped can be used just fine without wrapping.
