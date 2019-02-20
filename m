From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lepton: init at 1.2.1
Date: Wed, 20 Feb 2019 23:26:22 +0000
Message-ID: <56108.c465797027@nixpkgs.nixlore.dev>
In-Reply-To: <56108@nixpkgs.nixlore.dev>
References: <56108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56108#issuecomment-465797027
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even if we switch to using system dependencies (it wants a specific version of zlib and has it in-tree), I don't think it will work because it uses Intel SIMD intrinsics. There is SSE2NEON, but that may be outside of the scope of this package
