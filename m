From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wine64: build with LLVM from Nixpkgs instead of a binary distribution
Date: Thu, 17 Dec 2026 03:10:52 +0000
Message-ID: <598316.c7793657735@nixpkgs.nixlore.dev>
In-Reply-To: <598316@nixpkgs.nixlore.dev>
References: <598316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598316#issuecomment-7793657735
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated the PR with a fix for the ARM64EC issue on Linux (reported in https://github.com/NixOS/nixpkgs/pull/601129). I also added aarch64-linux NixOS tests, which caught the issue, and I disabled ARM64EC on Wine 11.0 because it’s only supported with MinGW on Wine 11.15 and newer.
