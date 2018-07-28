From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] grv: 0.1.2 -> 0.2.0
Date: Sat, 28 Jul 2018 09:33:21 +0000
Message-ID: <44137.c408595208@nixpkgs.nixlore.dev>
In-Reply-To: <44137@nixpkgs.nixlore.dev>
References: <44137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44137#issuecomment-408595208
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44137&attempt_id=19e332b1-036f-4ae1-8fa5-5c7ff0583525)

Attempted: julia_05, gitAndTools.grv, blsd, expect, julia, time

The following builds were skipped because they don't evaluate on x86_64-linux: (I, to, out...)

Partial log (click to expand)
```
	From worker 3:	     * bigfloat              in   0.24 seconds, maxrss  981.08 MB
	From worker 2:	     * bitarray              in 592.59 seconds, maxrss  984.54 MB
	From worker 4:	     * subarray              in 1299.16 seconds, maxrss  995.75 MB
	From worker 4:	     * spawn                       [stdio passthrough ok]
	From worker 2:	     * statistics            in  36.18 seconds, maxrss  987.91 MB
	From worker 2:	     * backtrace             in   0.00 seconds, maxrss  987.91 MB
	From worker 2:	     * priorityqueue         in   5.49 seconds, maxrss  997.14 MB
	From worker 4:	 in  44.93 seconds, maxrss 1020.81 MB
building of '/nix/store/hg28sfm1hwfdnqzhgk2xpkpjfgl85x86-julia-0.5.2.drv' timed out after 3600 seconds
error: build of '/nix/store/hg28sfm1hwfdnqzhgk2xpkpjfgl85x86-julia-0.5.2.drv' failed
```
