From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildNimPackage, buildNimSbom: use lib.extendMkDerivation
Date: Mon, 14 Dec 2026 13:37:24 +0000
Message-ID: <561257.rc4913816467@nixpkgs.nixlore.dev>
In-Reply-To: <561257.rc4913549101@nixpkgs.nixlore.dev>
References: <561257@nixpkgs.nixlore.dev> <561257.rc4913549101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561257#discussion_r4913816467
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-nim-package.nix b/pkgs/build-support/build-nim-package.nix

Makes the arguments allow to self reference via a function fixed as well as better override support via `.overrideAttrs`.
