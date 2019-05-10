From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tilix: 1.9.0 -> 1.9.3
Date: Fri, 10 May 2019 19:00:46 +0000
Message-ID: <61222.c491397115@nixpkgs.nixlore.dev>
In-Reply-To: <61222@nixpkgs.nixlore.dev>
References: <61222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61222#issuecomment-491397115
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't built it because I noticed it had to rebuild `ldc` however, I believe it fails like this on hydra as well and happened after the last staging-next iteration.

Quick check on hydra proves this is true https://nix-cache.s3.amazonaws.com/log/hxzygqhkhg4kqs2wdcmim65lp20vwbq3-ldc-1.15.0.drv

Though I'll still check locally.

__Edit__: can reproduce locally

##### cc @ThomasMader
