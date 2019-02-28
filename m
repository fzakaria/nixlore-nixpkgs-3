From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm/7/compiler-rt: define CMAKE_*_COMPILER_TARGET unconditionally
Date: Thu, 28 Feb 2019 04:41:17 +0000
Message-ID: <56502.c468135115@nixpkgs.nixlore.dev>
In-Reply-To: <56502@nixpkgs.nixlore.dev>
References: <56502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56502#issuecomment-468135115
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure but should this be `stdenv.targetPlatform.config`? For non-cross it'll be the same, so getting this right may be important for cross-compilation.  It's quite possible this is the correct value, but may be good to check...
