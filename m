From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clblas-cuda install failure due to nvidiatoolkit providing libOpenCL.so that refers to libOpenCL.so.1 but doesn't provide it
Date: Thu, 18 May 2017 21:09:03 +0000
Message-ID: <25902.c302542370@nixpkgs.nixlore.dev>
In-Reply-To: <25902@nixpkgs.nixlore.dev>
References: <25902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25902#issuecomment-302542370
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rycee @dezgeg @artuuge forgot to CC relevant people on this issue with `clblas-cuda` (should be an easy fix -- just add `ocl-icd` to the `buildInputs`)
