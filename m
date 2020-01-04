From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/60] glibc: 2.27 -> 2.30 WIP
Date: Sat, 04 Jan 2020 18:51:13 +0000
Message-ID: <66528.c570809575@nixpkgs.nixlore.dev>
In-Reply-To: <66528@nixpkgs.nixlore.dev>
References: <66528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66528#issuecomment-570809575
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They were never uploaded.  I just prepared the expressions, but I don't even have credentials to upload myself, and I was waiting for the aarch64 blocker anyway.  The `/nix/store/` paths above should still be in the official cache (so you can fetch them by `nix build /nix/store/foo`), but after that I used `nix-prefetch-url file:///nix/store/foo/...` or something similar to get the individual files (I don't remember details anymore).
