From: "fractuscontext" <fractuscontext@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: build DLLs for ARM64 Wine
Date: Mon, 07 Dec 2026 05:03:49 +0000
Message-ID: <596488.c7472349286@nixpkgs.nixlore.dev>
In-Reply-To: <596488@nixpkgs.nixlore.dev>
References: <596488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596488#issuecomment-7472349286
X-GitHub-Login: fractuscontext
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207050349.S7laozfs7kae8JEBON0WXNxDC_WMx8fD1UFvrTHJKek@z>

> Can we compile them offline and bundle the compiled files with the derivation? My concern with using the OS service is whether the compiled shaders are specific to the build machine’s GPU (meaning ones built on an M5 may not work on an M1). Though maybe for DXMT, that won’t matterin practice.

Short Answer: Yes
Long Answer: https://github.com/fractuscontext/wine-darwin-nix/blob/main/pkgs/dxmt_0_81/shaders-from-source.patch
