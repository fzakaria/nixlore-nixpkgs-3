From: "beviu" <beviu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cling: fix build failure
Date: Sun, 27 Dec 2026 21:18:49 +0000
Message-ID: <607705.c8130710784@nixpkgs.nixlore.dev>
In-Reply-To: <607705@nixpkgs.nixlore.dev>
References: <607705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607705#issuecomment-8130710784
X-GitHub-Login: beviu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227211849._Ep0aAh0SdK7Na39VOJ27GW2hErC_wrOs8e0F7e2nEo@z>

I found this PR that was merged: https://github.com/NixOS/nixpkgs/pull/575179
that looks like a patch for llvmPackages_21 and before to fix this error. It might fix the build here as well without pinning an older version of LLVM.
