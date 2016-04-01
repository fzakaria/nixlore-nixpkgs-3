From: "benmont" <benmont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmus: add gcc build dep for darwin
Date: Fri, 01 Apr 2016 23:43:58 +0000
Message-ID: <14204.c204608889@nixpkgs.nixlore.dev>
In-Reply-To: <14204@nixpkgs.nixlore.dev>
References: <14204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14204#issuecomment-204608889
X-GitHub-Login: benmont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't had a chance to look into this since I submitted the PR. When I
attempted to build on darwin, it failed on a gcc check in the configuration
script. If it can build with clang, something else needs to change for that
to work on darwin.

Michael

On Fri, Apr 1, 2016 at 5:30 PM, joachifm notifications@github.com wrote:

> Looks to me like cmus actively supports building with clang. Without
> explication, I move to close this.
> 
> —
> You are receiving this because you were mentioned.
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/14204#issuecomment-204593019
