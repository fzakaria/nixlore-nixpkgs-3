From: "fractuscontext" <fractuscontext@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: build DLLs for ARM64 Wine
Date: Mon, 07 Dec 2026 16:09:14 +0000
Message-ID: <596488.c7488143194@nixpkgs.nixlore.dev>
In-Reply-To: <596488@nixpkgs.nixlore.dev>
References: <596488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596488#issuecomment-7488143194
X-GitHub-Login: fractuscontext
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207160914.F6EccEmwM-EmQFGDdNZXtbbAEzj7RcGuZqW2Fd-5lkk@z>

> Given the direction #598316 went, I’m looking at whether the Linux-side of FEX can be built via cross and linked as suggested. That may or may not be useful for the Windows DLLs. Ideally, they both could use the same base derivation with fex-dlls providing the DLLs to users. If you’re also considering that route, I’m happy to hold off.

That was my original intention. I'll switch to pkgsCross.mingw-ucrt-{aarch64,arm64ec} from now on.
