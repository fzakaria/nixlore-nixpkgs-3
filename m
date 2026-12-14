From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildNimPackage, buildNimSbom: use lib.extendMkDerivation
Date: Mon, 14 Dec 2026 13:16:48 +0000
Message-ID: <561257.rc4913549101@nixpkgs.nixlore.dev>
In-Reply-To: <561257.patch.39b949922827@nixpkgs.nixlore.dev>
References: <561257@nixpkgs.nixlore.dev> <561257.patch.39b949922827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561257#discussion_r4913549101
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-nim-package.nix b/pkgs/build-support/build-nim-package.nix

The original implementation is quite convoluted.

Could you please elaborate what `buildNimPackage` does before and after this change?
