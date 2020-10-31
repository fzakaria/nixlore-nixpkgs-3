From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] Deprecate packageOverrides
Date: Sat, 31 Oct 2020 13:15:54 +0000
Message-ID: <43560.c719932380@nixpkgs.nixlore.dev>
In-Reply-To: <43560@nixpkgs.nixlore.dev>
References: <43560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43560#issuecomment-719932380
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`packageOverrides` occurs 46 times in the Nixpkgs manual, whereas `overlay` occurs 92 times.
The NixOS manual is 'worse' with 5 occurrences of `packageOverrides` and only two `overlay`s.

Documentation is actually the biggest problem here. If we update that, newcomers will probably never learn about `packageOverrides`. Deprecation only serves to make old codebases accessible to newcomers, but with the current documentation that's hard to argue.
