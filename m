From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] numpy: set lapack, blas sections
Date: Fri, 08 May 2020 02:05:23 +0000
Message-ID: <87220.r407950757@nixpkgs.nixlore.dev>
In-Reply-To: <87220@nixpkgs.nixlore.dev>
References: <87220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87220#pullrequestreview-407950757
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Given the number of rebuilds, this should probably go to `staging`.  But regardless I was able to build numpy/scipy/pandas successfully using both openblas and mkl :+1:

Reviewed-by: bhipple <bhipple@users.noreply.github.com>
