From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencl-clhpp: fix install directory
Date: Fri, 10 Apr 2020 19:22:00 +0000
Message-ID: <84924.r391617071@nixpkgs.nixlore.dev>
In-Reply-To: <84924@nixpkgs.nixlore.dev>
References: <84924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84924#pullrequestreview-391617071
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/84924
3 package failed to build:
arrayfire ethminer forge

6 package built:
clfft ethash luxcorerender mandelbulber opencl-clhpp opencl-info
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
