From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dmd,dtools,dub: 2.079.0 -> 2.079.1 and wrap ldc2 binary with $CC
Date: Fri, 11 May 2018 05:08:05 +0000
Message-ID: <40228.c388261058@nixpkgs.nixlore.dev>
In-Reply-To: <40228@nixpkgs.nixlore.dev>
References: <40228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40228#issuecomment-388261058
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamcofborg build dmd

I don't trigger the build of dtools and dub because they can not build due to the binutils problem.
