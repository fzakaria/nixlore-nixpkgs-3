From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] util-linux: 2.27.1 -> 2.28
Date: Fri, 13 May 2016 19:31:07 +0000
Message-ID: <15048.c219138412@nixpkgs.nixlore.dev>
In-Reply-To: <15048@nixpkgs.nixlore.dev>
References: <15048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15048#issuecomment-219138412
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why would this be a problem, util linux is not a dependency of nix or
stdenv.

On Fri, May 13, 2016, 7:57 AM Aneesh Agrawal notifications@github.com
wrote:

> Is it possible to specify both sha256 and sha512 hashes? From my
> understanding, fetchurl will simply use the strongest hash; I'm not sure if
> it will ignore hash types it doesn't know about.
> 
> —
> You are receiving this because you were mentioned.
> 
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/15048#issuecomment-219068105
