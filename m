From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zram-generator: use nix-update-script, update Cargo.lock
Date: Sat, 19 Dec 2026 22:32:36 +0000
Message-ID: <604827.rc4990265831@nixpkgs.nixlore.dev>
In-Reply-To: <604827.rc4990257792@nixpkgs.nixlore.dev>
References: <604827@nixpkgs.nixlore.dev> <604827.rc4990257792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604827#discussion_r4990265831
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zr/zram-generator/package.nix b/pkgs/by-name/zr/zram-generator/package.nix

It is necessary: see https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/rust.section.md#importing-a-cargolock-file-importing-a-cargolock-file

Though the normal thing is to use `ln -s`; I'll switch to that to save disk space
