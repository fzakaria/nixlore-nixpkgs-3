From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] futhark: init at 0.6.2
Date: Mon, 20 Aug 2018 16:45:57 +0000
Message-ID: <43865.c414384465@nixpkgs.nixlore.dev>
In-Reply-To: <43865@nixpkgs.nixlore.dev>
References: <43865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43865#issuecomment-414384465
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was able to compile some examples with it, so futhark should be fine.

Unfortunately couldn't execute them, as I couldn't get OpenCL to work on my hardware (yet).

`opencl-info` complains
```
ERROR: clGetPlatformIDs(-1001)
```

Thinkpad T460p with i7-6820HQ, currently not using the nvidia card `NVIDIA Corporation GM108M [GeForce 940MX]` at all. According to [this](https://en.wikichip.org/wiki/intel/core_i7/i7-6820hq), the Intel Graphics should support OpenCL on it's own, so not really sure what do do here to get it working `¯\_(ツ)_/¯`
