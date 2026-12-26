From: "lonnywong" <lonnywong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tsshd: 0.1.11 -> 0.1.12
Date: Sat, 26 Dec 2026 17:12:59 +0000
Message-ID: <607571.rc5061807908@nixpkgs.nixlore.dev>
In-Reply-To: <607571.rc5061522018@nixpkgs.nixlore.dev>
References: <607571@nixpkgs.nixlore.dev> <607571.rc5061522018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607571#discussion_r5061807908
X-GitHub-Login: lonnywong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ts/tsshd/package.nix b/pkgs/by-name/ts/tsshd/package.nix

Thanks for the suggestion! Removed the unused `fetchpatch` argument.
