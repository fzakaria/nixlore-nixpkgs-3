From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How should we build packages with clang and OpenMP?
Date: Tue, 11 Feb 2020 14:04:20 +0000
Message-ID: <79818.c584649240@nixpkgs.nixlore.dev>
In-Reply-To: <79818@nixpkgs.nixlore.dev>
References: <79818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79818#issuecomment-584649240
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for pointing this out; I'd like to fix this in nextpnr if possible. Is there any way to get the corresponding `llvmPackages` from a clang `stdenv.cc`?
