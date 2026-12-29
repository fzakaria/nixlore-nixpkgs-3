From: "fractuscontext" <fractuscontext@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: build DLLs for ARM64 Wine
Date: Tue, 29 Dec 2026 15:49:06 +0000
Message-ID: <596488.c8191104220@nixpkgs.nixlore.dev>
In-Reply-To: <596488@nixpkgs.nixlore.dev>
References: <596488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596488#issuecomment-8191104220
X-GitHub-Login: fractuscontext
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



> Also, should I make separate PR for [andre4ik3@0106d1d](https://github.com/andre4ik3/nixpkgs/commit/0106d1db5424a65d84903799e7734321bfcb1831) or @reckenrode you could put it into #596152? tbh it can just be `$out/lib/wine/aarch64-unix/wine.app` instead of a for-loop with `*`


Regarding this, I'm curious why not just `stripExclude = [ "lib/wine/*/wine.app/*" ];`
